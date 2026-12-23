#!/usr/bin/env python3
"""Render the public fixtures with eSpeak NG's built-in formant voices."""

import argparse
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile
import wave

LAB = Path(__file__).resolve().parents[1] / "app/tool/larp_stt"
SAMPLE_RATE = 16000
# Display the Hinglish reference in Latin script and render it in Devanagari.
SPOKEN = {
    "hx_clock": "आज शाम छे बजे मुझे इलेक्ट्रिसिटी बिल पे करना है।",
    "hx_correction": "मुझे आशा को दो घंटे में कॉल करना है, ऐक्चुअली तीन घंटे में।",
    "hx_negated": "मुझे आशा को कॉल करने का रिमाइंडर मत देना।",
}


def pcm(text, voice, espeak, ffmpeg):
    with tempfile.TemporaryDirectory() as tmp:
        path = Path(tmp) / "speech.wav"
        subprocess.run([espeak, "-v", voice, "-s", "145", "-w", path, "--", text], check=True)
        return subprocess.check_output([
            ffmpeg, "-v", "error", "-i", path, "-ac", "1", "-ar", str(SAMPLE_RATE),
            "-f", "s16le", "-",
        ])


def write(path, samples):
    path.parent.mkdir(parents=True, exist_ok=True)
    with wave.open(str(path), "wb") as output:
        output.setparams((1, 2, SAMPLE_RATE, 0, "NONE", "not compressed"))
        output.writeframes(samples)
    return hashlib.sha256(path.read_bytes()).hexdigest()


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--espeak", default="espeak-ng")
    parser.add_argument("--ffmpeg", default="ffmpeg")
    args = parser.parse_args()
    manifest = LAB / "qualification/cases.json"
    cases = json.loads(manifest.read_text())
    for case in cases:
        case_id = case["id"]
        voice = "hi" if case_id.startswith(("hi_", "hx_")) else "en-in"
        text = SPOKEN.get(case_id, case["transcript"])
        samples = pcm(text, voice, args.espeak, args.ffmpeg) if text else bytes(SAMPLE_RATE * 2)
        if case_id == "en_decline":
            # Give the second independent decision its own content hash.
            samples += bytes(2 * 1024)
        case["voice"] = f"eSpeak NG {voice}" if text else "digital silence"
        case["sha256"] = write(manifest.with_name(f"{case_id}.wav"), samples)
    manifest.write_text(json.dumps(cases, ensure_ascii=False, indent=2) + "\n")
    for case_id, name in (("en_five_minutes", "reminder"), ("silence", "silence")):
        source = manifest.with_name(f"{case_id}.wav")
        target = LAB / f"fixtures/{name}.wav"
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(source.read_bytes())


if __name__ == "__main__":
    main()
