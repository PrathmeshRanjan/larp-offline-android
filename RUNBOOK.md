# Build and verify the Android lab

Start with the Flutter reminder demo and Tara INT8. Build and provision on a
host computer with network access. The phone runs capture, inference, review,
and notifications locally. A physical ARM64 Android phone running Android 10
or newer is required for this Flutter debug build. The original validation
device ran Android 15.

## Run the host checks

Install Python 3.11+, JDK 21, and Flutter 3.44.5. From the checkout root:

~~~sh
./tools/test-native.sh
cd app
flutter pub get
flutter gen-l10n
flutter analyze --no-pub
flutter test --no-pub
~~~

The suite checks WAV identity, clock preservation, retry, replay, model-output
validation, abstention, review and effect recovery. The tests use stand-ins
for speech or language-model workers and Android system delivery.

## Public checkout verification

A fresh anonymous checkout passed 24 Flutter tests, five native Java suites,
and Flutter static analysis. Both Android APKs built and passed signature
verification. Their manifests disable backup and omit Internet permission. The
public Maya checkpoint was repacked on the host, and all eight model and
tokenizer files matched the original SHA-256 pins byte for byte. Phone results
in the benchmark report come from the earlier hardware runs.

## Model and runtime sources

The [asset lock](app/tool/larp_stt/model-lock.json) lists relative paths,
byte sizes, and SHA-256 digests. Build scripts check runtime files, and
provisioning checks weights on both host and phone. The active model
weights and APKs are external to this checkout.

| Component | Source |
| --- | --- |
| ARM64 ASR runner and ONNX Runtime | [Sherpa-ONNX v2.0.3 Termux release](https://github.com/k2-fsa/sherpa-onnx/releases/tag/v2.0.3) |
| C++ runtime | [Termux ARM64 libc++ version 30](https://packages.termux.dev/apt/termux-main/pool/main/libc/libc%2B%2B/libc%2B%2B_30_aarch64.deb) |
| Tara INT8 | [Sherpa ONNX third-party export of Trelis Tara](https://huggingface.co/mtr1920/sherpa-onnx-whisper-tara-int8/tree/fac80907a471779e9012c121df5a2464635f0da8) |
| Maya INT8 | [Maya Transcribe base checkpoint](https://huggingface.co/maya-research/maya-transcribe/tree/a7acd1a9e0a2476114e7456ef42a71fc3344fdb1) and [repack tool](tools/repack-maya.py) |
| Qwen3-4B Q4_K_M | [Qwen GGUF checkpoint](https://huggingface.co/Qwen/Qwen3-4B-GGUF/blob/main/Qwen3-4B-Q4_K_M.gguf) |
| Qwen runner | [llama.cpp b12927 Android ARM64 release](https://github.com/ggml-org/llama.cpp/releases/tag/b12927) |

### Get the Flutter runtime and Tara weights

From the checkout root, put artifacts in the ignored model-assets directory.
The model is about 1.8 GB. Use a shell with curl, tar, and ar installed.

~~~sh
export LAB="$PWD/model-assets"
mkdir -p "$LAB/next/tools" "$LAB/next/tara-sherpa" "$LAB/termux"
curl -fL --retry 2 \
  "https://github.com/k2-fsa/sherpa-onnx/releases/download/v2.0.3/sherpa-onnx-v2.0.3-android-aarch64-termux-shared.tar.bz2" \
  -o "$LAB/sherpa.tar.bz2"
tar -xf "$LAB/sherpa.tar.bz2" -C "$LAB/next/tools"

curl -fL --retry 2 \
  "https://packages.termux.dev/apt/termux-main/pool/main/libc/libc%2B%2B/libc%2B%2B_30_aarch64.deb" \
  -o "$LAB/libcxx.deb"
(
  cd "$LAB/termux"
  ar x ../libcxx.deb
  tar -xf data.tar.*
)
export LARP_CXX_LIBRARY="$(find "$LAB/termux" -type f -name libc++_shared.so -print -quit)"

TARA_SOURCE=https://huggingface.co/mtr1920/sherpa-onnx-whisper-tara-int8/resolve/fac80907a471779e9012c121df5a2464635f0da8
for file in tara-encoder.int8.onnx tara-decoder.int8.onnx tara-tokens.txt; do
  curl -fL --retry 2 "$TARA_SOURCE/$file" -o "$LAB/next/tara-sherpa/$file" || break
done
~~~

### Build the Flutter APK

Install Gradle 8.14.2 and Android SDK Platform 36, Build Tools 36.0.0,
Platform Tools, and NDK 28.2.13676358. Set FLUTTER_SDK, GRADLE, and
ANDROID_SDK_ROOT to the respective installation directories. Run the host
checks once to resolve the Dart dependencies and generate localizations.
Then return to the checkout root.

~~~sh
python3 app/tool/larp_stt/build_flutter_lab.py \
  --flutter "$FLUTTER_SDK/bin/flutter" \
  --gradle "$GRADLE/bin/gradle" \
  --sdk "$ANDROID_SDK_ROOT" \
  --lab "$LAB" --cxx-library "$LARP_CXX_LIBRARY" --output out/flutter

APK=out/flutter/larp-local-speech-debug.apk
"$ANDROID_SDK_ROOT/build-tools/36.0.0/aapt2" dump permissions "$APK"
adb install -r "$APK"
python3 app/tool/larp_stt/lab.py provision --package ai.larp.localspeech --lab "$LAB" tara
adb shell am start -n ai.larp.localspeech/.SpeechLabActivity
~~~

Use a test phone or test profile for the debuggable app. Allow microphone and
notification access when needed. Enable **Alarms & reminders** for the lab
in Android's special app access settings if the review card says it is blocked.
The APK declares microphone, notification, exact alarm and boot permissions.

### Check the phone flow

1. Before provisioning, run the five-minute fixture. It should remain pending
   with no reminder effect. Provision and retry. The original capture time
   should stay the same. Use a fresh fixture identity or a new microphone
   recording to test a later due time.
2. With airplane mode on and Wi-Fi off, replay the included WAV or tap
   **Record with phone mic** and say “Remind me to call the office in five
   minutes.” Stop recording. The due instant should be capture start plus five
   minutes, and the card should show the recognized words.
3. Tap **Accept** while the due time is still in the future. Relaunch the lab
   or reboot the phone, unlock before the due time, and wait for one notification.
   For a clearer reboot window, edit the due time before accepting.
4. Use the distinct decline fixture and tap **Reject**. Replay it and check
   that no new effect appears. Digital silence should finalize with no words.
   Leaving the foreground mid-recording should keep any usable prefix
   marked interrupted and ineligible for reminder generation.

### Add Maya Transcribe

The benchmark used a local Maya INT8 repack. Start from the pinned Maya
checkpoint and the published
[Sherpa Qwen3-ASR 0.6B INT8 graph package](https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/sherpa-onnx-qwen3-asr-0.6B-int8-2026-03-25.tar.bz2).
Extract the graph package and set the last argument before the output below
to the directory with its three ONNX files. The tool verifies the input
checkpoint and graph digests, maps all 611 learned tensors, and materializes
the tokenizer expected by Sherpa. The final files are checked against the
existing asset lock during provisioning.

~~~sh
MAYA_SOURCE=https://huggingface.co/maya-research/maya-transcribe/resolve/a7acd1a9e0a2476114e7456ef42a71fc3344fdb1
mkdir -p "$LAB/maya-source"
for file in model.safetensors config.json tokenizer.json tokenizer_config.json; do
  curl -fL --retry 2 "$MAYA_SOURCE/$file" -o "$LAB/maya-source/$file" || break
done
python3 -m venv "$LAB/maya-env"
"$LAB/maya-env/bin/python" -m pip install numpy==2.5.5 onnx==1.19.1
"$LAB/maya-env/bin/python" tools/repack-maya.py \
  "$LAB/maya-source" /path/to/extracted-sherpa-qwen3-asr "$LAB/assets/maya-int8"
python3 app/tool/larp_stt/lab.py provision --package ai.larp.localspeech --lab "$LAB" maya
~~~

### Run the separate Qwen reasoning lab

Stage the official GGUF at **qwen/Qwen3-4B-Q4_K_M.gguf** under LAB. Extract
the b12927 Android ARM64 tarball under **llama/b12927/**, so the runner path is
**llama/b12927/llama-b12927/llama-completion**. Keep the runtime libraries
alongside the runner. This builds a second, native Java APK with a different
package name. Transfer the weights over USB via its own provisioning command.
The GGUF is about 2.5 GB.

~~~sh
python3 app/tool/larp_stt/lab.py build --sdk "$ANDROID_SDK_ROOT" \
  --lab "$LAB" --cxx-library "$LARP_CXX_LIBRARY" --output out/native
adb install -r out/native/larp-stt-lab.apk
python3 app/tool/larp_stt/lab.py provision --lab "$LAB" tara qwen
adb shell am start -n ai.larp.sttlab/.ReplayActivity
~~~

To test scheduling in this lane, use **Import local WAV** with one of the
synthetic clips and select **Use test time**, or use live capture. The built-in
replay buttons use an untrusted capture clock, so they can exercise extraction
but cannot schedule. For the paired scoring protocol, reuse byte-identical
WAVs and a fixed capture time for all model variants. Record fresh timings
and cached results separately. See [reasoning measurements and scorer](benchmarks/README.md#on-device-reasoning-and-reminder-extraction).

## Regenerate the public WAVs

The [fixture manifest](app/tool/larp_stt/qualification/cases.json) includes the
script, scenario and waveform digest for each case. To recreate the fixtures
with eSpeak NG's built-in voices and FFmpeg, run:

~~~sh
python3 tools/generate-fixtures.py
~~~

Alternate synthesizer versions can change bytes. The generator updates the
manifest digest for each WAV it writes.
