"""Put a Qwen3-ASR 0.6B fine-tune into the verified Sherpa INT8 graph."""
import argparse
import gc
import json
import mmap
from pathlib import Path
import re
import hashlib
import shutil

import numpy as np
import onnx

parser = argparse.ArgumentParser()
parser.add_argument("source", type=Path)
parser.add_argument("template", type=Path, help="Extracted Sherpa Qwen3-ASR 0.6B INT8 package")
parser.add_argument("output", type=Path)
parser.add_argument("--tokenizer-only", action="store_true")
args = parser.parse_args()
template = args.template

def write_tokenizer(source, destination):
    destination.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(source / "tokenizer.json", destination / "tokenizer.json")
    tokenizer = json.loads((source / "tokenizer.json").read_text())
    config = json.loads((source / "tokenizer_config.json").read_text())
    config["extra_special_tokens"] = config["model_specific_special_tokens"]
    tokens = tokenizer["added_tokens"]
    if not any(token["id"] == 151704 and token["content"] == "<asr_text>" for token in tokens):
        raise ValueError("The Maya ASR token has an unexpected ID")
    config["added_tokens_decoder"] = {
        str(token["id"]): {key: value for key, value in token.items() if key != "id"}
        for token in tokens
    }
    bpe = tokenizer["model"]
    assert bpe["type"] == "BPE"
    merges = [" ".join(row) if isinstance(row, list) else row for row in bpe["merges"]]
    (destination / "tokenizer_config.json").write_text(json.dumps(config, ensure_ascii=False, indent=2) + "\n")
    (destination / "vocab.json").write_text(json.dumps(bpe["vocab"], ensure_ascii=False))
    (destination / "merges.txt").write_text("#version: 0.2\n" + "\n".join(merges) + "\n")
    (destination / "added_tokens.json").write_text(
        json.dumps({token["content"]: token["id"] for token in tokens}, ensure_ascii=False)
    )


write_tokenizer(args.source, args.output / "tokenizer")
if args.tokenizer_only:
    raise SystemExit(0)

input_pins = {
    args.source / "model.safetensors": "0f43f529c2b400dc8fac7faa9bc7550e6c0bcc4d72a3d3e6f6c4d4b56da281d7",
    template / "conv_frontend.onnx": "d22dc4423e0940e49884e903d2ea2f7e5567c14fc1aed97e4e26d6b8f208ef9e",
    template / "encoder.int8.onnx": "60748d3e6744a57c9c91e1b17424a6c2990567e8adceb0783940c03ed98fa9d9",
    template / "decoder.int8.onnx": "4f6885be5959ae26af3089d38ee7972c5fafbeeb1cf8d5e76eab6d8b61ca5771",
}
for path, expected in input_pins.items():
    with path.open("rb") as artifact:
        if hashlib.file_digest(artifact, "sha256").hexdigest() != expected:
            raise ValueError(f"Unexpected input build: {path}")

model_config = json.loads((args.source/"config.json").read_text())
thinker = model_config.get("thinker_config", model_config)
text_config = thinker["text_config"]
rope = text_config.get("rope_parameters") or text_config
assert (text_config["hidden_size"],text_config["num_hidden_layers"],text_config["vocab_size"],
        text_config["tie_word_embeddings"],rope["rope_theta"]) == (1024,28,151936,True,1000000)
args.output.mkdir(exist_ok=True)
used = set()
report = {}
with (args.source/"model.safetensors").open("rb") as sf:
    header_length = int.from_bytes(sf.read(8),"little")
    header = json.loads(sf.read(header_length))
    header.pop("__metadata__",None)
    assert len(header)==611 and all(v["dtype"]=="BF16" for v in header.values())
    source = mmap.mmap(sf.fileno(),0,access=mmap.ACCESS_READ)
    is_maya = "model.language_model.embed_tokens.weight" in header

    def original(key):
        if key == "thinker.lm_head.weight":
            key = "thinker.model.embed_tokens.weight"
        if not is_maya:
            return key
        if key.startswith("thinker.audio_tower.proj1."):
            return key.replace("thinker.audio_tower.proj1.","model.multi_modal_projector.linear_1.")
        if key.startswith("thinker.audio_tower.proj2."):
            return key.replace("thinker.audio_tower.proj2.","model.multi_modal_projector.linear_2.")
        if key.startswith("thinker.audio_tower."):
            return key.replace("thinker.audio_tower.","model.audio_tower.")
        if key.startswith("thinker.model."):
            return key.replace("thinker.model.","model.language_model.")
        raise ValueError(f"Unexpected weight path {key}")

    def weight(key, tensor, transpose=False):
        name = original(key)
        meta = header[name]
        offset = header_length+8+meta["data_offsets"][0]
        arr = np.ndarray(meta["shape"],dtype="<u2",buffer=source,offset=offset)
        if transpose:
            arr = arr.T
        if arr.shape != tuple(tensor.dims):
            raise ValueError(f"{name}: shape {arr.shape} != {tuple(tensor.dims)}")
        used.add(name)
        report[tensor.name]=name
        return arr

    def float32(bits):
        return (bits.astype(np.uint32)<<16).view(np.float32)

    def assign(tensor, arr):
        data=arr.tobytes(order="C")
        dtype = onnx.helper.tensor_dtype_to_np_dtype(tensor.data_type)
        if arr.dtype != dtype or arr.shape != tuple(tensor.dims):
            raise ValueError(f"Tensor format mismatch for {tensor.name}: {arr.dtype} {arr.shape}")
        for field in ("float_data","int32_data","int64_data","double_data","uint64_data"):
            tensor.ClearField(field)
        tensor.raw_data=data

    def replace_float(tensor, key, transpose=False):
        assert tensor.data_type==onnx.TensorProto.FLOAT
        assign(tensor, float32(weight(key,tensor,transpose)))

    def symmetric_float_limits(lo, hi):
        maxabs=np.maximum(np.abs(lo),np.abs(hi))
        return np.where(maxabs==0,1.0,maxabs/127).astype(np.float32)

    def replace_quant(nodes, name, key, transpose, symmetric):
        tensor=nodes[name]
        assert name.endswith("_quantized")
        stem=name[:-len("_quantized")]
        scales=nodes[stem+"_scale"]
        zero_points=nodes[stem+"_zero_point"]
        arr=weight(key,tensor,transpose)
        assert arr.ndim==2
        dtype=np.int8 if symmetric else np.uint8
        assert tensor.data_type==(onnx.TensorProto.INT8 if symmetric else onnx.TensorProto.UINT8)
        assert zero_points.data_type==tensor.data_type
        q=np.empty(arr.shape,dtype=dtype)

        def params(lo,hi):
            if symmetric:
                return symmetric_float_limits(lo,hi),np.zeros_like(lo,dtype=dtype)
            lo,hi=np.minimum(lo,0),np.maximum(hi,0)
            width=hi-lo
            sc=np.where(width==0,1.0,width/255).astype(np.float32)
            return sc,np.clip(np.rint(-lo/sc),0,255).astype(dtype)

        lo,hi=(-127,127) if symmetric else (0,255)
        if tuple(scales.dims)==(arr.shape[1],):
            sc=np.empty(arr.shape[1],dtype=np.float32)
            zp=np.empty(arr.shape[1],dtype=dtype)
            for k in range(0,arr.shape[1],256):
                stop=min(k+256,arr.shape[1])
                f=float32(arr[:,k:stop])
                sc[k:stop],zp[k:stop]=params(f.min(axis=0),f.max(axis=0))
                q[:,k:stop]=np.clip(np.rint(f/sc[k:stop])+zp[k:stop],lo,hi).astype(dtype)
        elif not scales.dims:
            mn,mx=0.,0.
            for k in range(0,arr.shape[0],512):
                f=float32(arr[k:k+512,:])
                mn=min(mn,float(f.min()))
                mx=max(mx,float(f.max()))
            sc,zp=params(np.array(mn,np.float32),np.array(mx,np.float32))
            for k in range(0,arr.shape[0],512):
                f=float32(arr[k:k+512,:])
                q[k:k+512,:]=np.clip(np.rint(f/sc)+zp,lo,hi).astype(dtype)
        else:
            raise ValueError(f"Unsupported weight scale {scales.dims}")
        assign(tensor,q)
        assign(scales,sc)
        assign(zero_points,zp)

    matrices={"encoder": {"q_proj","k_proj","v_proj","out_proj","fc1","fc2"},
              "decoder": {"q_proj","k_proj","v_proj","o_proj","gate_proj","up_proj","down_proj"}}
    for filename in ("conv_frontend.onnx","encoder.int8.onnx","decoder.int8.onnx"):
        graph=onnx.load(template/filename,load_external_data=False)
        weights={tensor.name:tensor for tensor in graph.graph.initializer}
        if filename=="conv_frontend.onnx":
            for name,tensor in weights.items():
                if name.startswith("audio_tower.conv2d"):
                    replace_float(tensor,"thinker."+name)
                else:
                    assert name=="onnx::MatMul_457"
                    replace_float(tensor,"thinker.audio_tower.conv_out.weight",True)
        else:
            encoder=filename.startswith("encoder")
            phase="encoder" if encoder else "decoder"
            prefix="backend.audio_tower." if encoder else "thinker.model."
            for name,tensor in weights.items():
                if name.startswith(prefix) and name.endswith((".weight",".bias")):
                    replace_float(tensor,name.replace("backend.","thinker.",1) if encoder else name)
            if not encoder:
                replace_quant(weights,"thinker.model.embed_tokens.weight_quantized",
                              "thinker.model.embed_tokens.weight",False,False)
            for node in graph.graph.node:
                if node.op_type!="MatMulInteger":
                    continue
                op=re.fullmatch(r"([a-zA-Z0-9_]+?)(?:_(\d+))?",node.name.split("/")[-2])
                assert op, node.name
                name,index=op.group(1),int(op.group(2) or 0)
                if encoder:
                    if name in {"proj1","proj2"}:
                        key=f"thinker.audio_tower.{name}.weight"
                    else:
                        assert name in matrices[phase],name
                        prefix=f"thinker.audio_tower.layers.{index}."
                        key=prefix+("self_attn." if name.endswith("_proj") else "")+name+".weight"
                elif name=="lm_head":
                    key="thinker.lm_head.weight"
                else:
                    assert name in matrices[phase],name
                    family="mlp" if name in {"gate_proj","up_proj","down_proj"} else "self_attn"
                    key=f"thinker.model.layers.{index}.{family}.{name}.weight"
                replace_quant(weights,node.input[1],key,True,encoder)
        destination=args.output/filename
        onnx.save_model(graph,destination)
        print(filename,"updated",len(report),"tensors",flush=True)
        del weights,graph
        gc.collect()
    missing=set(header)-used
    if missing:
        raise ValueError(f"Missing {len(missing)} checkpoint tensors: {sorted(missing)[:15]}")
    print("All",len(used),"learned tensors matched",flush=True)
    (args.output/"weight-map.json").write_text(json.dumps(report,indent=2)+"\n")
