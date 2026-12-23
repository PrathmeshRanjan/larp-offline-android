#!/usr/bin/env python3
"""Build the isolated Android Flutter speech lab from the existing app and pinned runtimes."""

import argparse
import hashlib
import os
from pathlib import Path
import shutil
import sys

from lab import PINS, SPEECH_RUNTIME, TOOL, run, verify_file

APP = TOOL.parents[1]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--flutter", type=Path, required=True, help="Flutter SDK's bin/flutter")
    parser.add_argument("--gradle", type=Path, required=True, help="Gradle 8.14.2 launcher")
    parser.add_argument("--sdk", type=Path, required=True)
    parser.add_argument("--lab", type=Path, required=True, help="Directory containing the pinned artifacts")
    parser.add_argument("--cxx-library", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--offline", action="store_true", help="Resolve Gradle dependencies from cache")
    args = parser.parse_args()
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    stage = output / "stage"
    assets = stage / "assets"
    assets.mkdir(parents=True, exist_ok=True)
    native = stage / "jniLibs/arm64-v8a"
    native.mkdir(parents=True, exist_ok=True)
    sources = stage / "src"
    sources.mkdir(parents=True, exist_ok=True)

    for pin in PINS["runtime"]:
        if pin["target"] not in SPEECH_RUNTIME:
            continue
        source = args.cxx_library if pin["source"] == "@cxx" else args.lab / pin["source"]
        shutil.copy2(verify_file(source, pin), native / pin["target"])
    shutil.copy2(TOOL / "model-lock.json", assets / "model-lock.json")
    shutil.copytree(TOOL / "qualification", assets / "qualification", dirs_exist_ok=True)
    for name in ("MicrophoneCapture", "NativeDecoder", "ReplayStore", "Romanizer"):
        shutil.copy2(TOOL / f"src/ai/larp/sttlab/{name}.java", sources)
    reminder_sources = APP / "android/app/src/main"
    for path in (reminder_sources / "java/com/friend/ios/reminders").glob("*.java"):
        shutil.copy2(path, sources)
    shutil.copy2(reminder_sources / "kotlin/com/friend/ios/reminders/LocalReminderChannel.kt", sources)

    run(args.flutter.resolve(), "build", "bundle", "--no-pub", "--debug", "--target-platform", "android-arm64",
        "--target", "lib/larp_reminder_lab.dart", "--dart-define=OMI_APP_PROFILE=local_dev", cwd=APP)
    bundle = assets / "flutter_assets"
    if bundle.is_symlink():
        bundle.unlink()
    bundle.symlink_to(APP / "build/flutter_assets", target_is_directory=True)
    engine = (args.flutter.resolve().parents[1] / "bin/cache/engine.stamp").read_text().strip()
    options = ["--offline"] if args.offline else []
    run(args.gradle.resolve(), "-p", TOOL / "flutter_android", "--project-cache-dir", output / "gradle-cache",
        "--max-workers", "2", *options, f"-PlarpStage={stage}", f"-PlarpFlutterEngine=1.0.0-{engine}",
        f"-PlarpBuild={output / 'gradle-build'}", f"-PlarpPython={sys.executable}", "assembleDebug",
        env={**os.environ, "ANDROID_HOME": str(args.sdk.resolve()), "ANDROID_SDK_ROOT": str(args.sdk.resolve())})
    apk = output / "larp-local-speech-debug.apk"
    (output / "gradle-build/outputs/apk/debug/larp-local-speech-lab-debug.apk").replace(apk)
    with apk.open("rb") as file:
        print(f"{hashlib.file_digest(file, 'sha256').hexdigest()}  {apk}")


if __name__ == "__main__":
    main()
