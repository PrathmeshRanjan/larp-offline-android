#!/usr/bin/env python3
"""Build the offline Android replay APK and provision pinned model files over USB."""

import argparse
import hashlib
import json
from pathlib import Path, PurePosixPath
import shlex
import subprocess
import tempfile
from zipfile import ZIP_DEFLATED, ZIP_STORED, ZipFile

TOOL = Path(__file__).resolve().parent
PACKAGE = "ai.larp.sttlab"
FLUTTER_PACKAGE = "ai.larp.localspeech"
SPEECH_RUNTIME = {"libsherpa_runner.so", "libonnxruntime.so", "libc++_shared.so"}
PINS = json.loads((TOOL / "model-lock.json").read_text())


def verify_file(path, pin):
    if path.stat().st_size != pin["bytes"]:
        raise ValueError(f"Wrong size for {path}")
    with path.open("rb") as artifact:
        if hashlib.file_digest(artifact, "sha256").hexdigest() != pin["sha256"]:
            raise ValueError(f"SHA-256 mismatch for {path}")
    return path


def run(*args, **kwargs):
    return subprocess.run(args, check=True, **kwargs)


def build(args):
    args.output.mkdir(parents=True, exist_ok=True)
    android = args.sdk / "platforms/android-36/android.jar"
    tools = args.sdk / "build-tools" / args.build_tools
    runtime = {}
    for pin in PINS["runtime"]:
        source = args.cxx_library if pin["source"] == "@cxx" else args.lab / pin["source"]
        runtime[pin["target"]] = verify_file(source, pin)
    with tempfile.TemporaryDirectory(dir=args.output) as temporary:
        work = Path(temporary)
        for name in ("generated", "classes", "dex"):
            (work / name).mkdir()
        resources = work / "resources.zip"
        base = work / "unsigned.apk"
        run(tools / "aapt2", "compile", "--dir", TOOL / "res", "-o", resources)
        run(tools / "aapt2", "link", "-I", android, "--manifest", TOOL / "AndroidManifest.xml",
            "--java", work / "generated", "-o", base, resources)
        run("javac", "--release", "8", "-cp", android, "-d", work / "classes",
            *sorted((TOOL / "src").rglob("*.java")), *sorted((work / "generated").rglob("*.java")))
        java = work / "classes.jar"
        with ZipFile(java, "w") as archive:
            for entry in sorted((work / "classes").rglob("*.class")):
                archive.write(entry, entry.relative_to(work / "classes"))
        run(tools / "d8", "--min-api", "28", "--lib", android, "--output", work / "dex", java)
        with ZipFile(base, "a") as apk:
            apk.write(work / "dex/classes.dex", "classes.dex", ZIP_DEFLATED)
            apk.write(TOOL / "model-lock.json", "assets/model-lock.json", ZIP_DEFLATED)
            for asset in sorted((TOOL / "assets").iterdir()):
                if asset.is_file():
                    apk.write(asset, f"assets/{asset.name}", ZIP_DEFLATED)
            for fixture in sorted((TOOL / "fixtures").glob("*.wav")):
                apk.write(fixture, f"assets/{fixture.name}", ZIP_DEFLATED)
            for name, source in runtime.items():
                apk.write(source, f"lib/arm64-v8a/{name}", ZIP_STORED)
        aligned = work / "aligned.apk"
        run(tools / "zipalign", "-P", "16", "-f", "4", base, aligned)
        base.unlink()
        key = args.output / "lab-debug.keystore"
        if not key.exists():
            run("keytool", "-genkeypair", "-keystore", key, "-storepass", "android", "-keypass", "android",
                "-alias", "larp-lab", "-keyalg", "RSA", "-keysize", "2048", "-validity", "3650",
                "-dname", "CN=Larp Speech Lab")
            key.chmod(0o600)
        signed = work / "signed.apk"
        run(tools / "apksigner", "sign", "--ks", key, "--ks-pass", "pass:android",
            "--out", signed, aligned)
        run(tools / "apksigner", "verify", signed)
        permissions = run(tools / "aapt2", "dump", "permissions", signed, capture_output=True, text=True).stdout
        declared = {line.strip() for line in permissions.splitlines() if "permission" in line}
        expected = {f"uses-permission: name='android.permission.{name}'" for name in (
            "RECORD_AUDIO", "POST_NOTIFICATIONS", "SCHEDULE_EXACT_ALARM", "RECEIVE_BOOT_COMPLETED"
        )}
        if declared != expected:
            raise RuntimeError(f"Unexpected APK permissions:\n{permissions}")
        apk = args.output / "larp-stt-lab.apk"
        signed.replace(apk)
        print(apk)


def provision(args):
    if args.package == FLUTTER_PACKAGE and "qwen" in args.model:
        raise ValueError("The Flutter speech lab uses Tara and Maya only")
    pin_sets = [PINS["models"][model]["files"] for model in args.model]
    for pins in pin_sets:
        for pin in pins:
            verify_file(args.lab / pin["source"], pin)

    def on_device(script, **kwargs):
        command = shlex.join(["run-as", args.package, "sh", "-c", script])
        return run(args.adb, "shell", "-T", command, **kwargs)

    on_device("test -d no_backup || mkdir no_backup")
    for model, pins in zip(args.model, pin_sets):
        for pin in pins:
            target = PurePosixPath("no_backup", "models", model, pin["target"])
            name, directory = shlex.quote(str(target)), shlex.quote(str(target.parent))
            sha = pin["sha256"]
            digest = f'toybox sha256sum {name} 2>/dev/null | cut -d " " -f 1'
            installed = on_device(digest, capture_output=True, text=True).stdout.strip()
            if installed != sha:
                # Publish a fully transferred, verified file in one rename.
                command = (
                    f'mkdir -p {directory} && temp=$(mktemp {name}.XXXXXX) || exit 1; '
                    f'trap \'rm -f "$temp"\' EXIT; cat > "$temp" && '
                    f'[ "$(toybox sha256sum "$temp" | cut -d " " -f 1)" = {sha} ] && '
                    f'mv -f "$temp" {name}'
                )
                with (args.lab / pin["source"]).open("rb") as artifact:
                    on_device(command, stdin=artifact)
            print(f"{model}/{pin['target']} verified", flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(required=True)
    apk = sub.add_parser("build")
    apk.add_argument("--sdk", type=Path, required=True)
    apk.add_argument("--build-tools", default="36.0.0", help="Android build-tools version under the SDK")
    apk.add_argument("--output", type=Path, required=True)
    apk.add_argument("--cxx-library", type=Path, required=True)
    apk.add_argument("--lab", type=Path, required=True)
    apk.set_defaults(action=build)
    transfer = sub.add_parser("provision")
    transfer.add_argument("--lab", type=Path, required=True)
    transfer.add_argument("--adb", default="adb")
    transfer.add_argument("--package", choices=(PACKAGE, FLUTTER_PACKAGE), default=PACKAGE)
    transfer.add_argument("model", nargs="+", choices=tuple(PINS["models"]))
    transfer.set_defaults(action=provision)
    args = parser.parse_args()
    args.action(args)


if __name__ == "__main__":
    main()
