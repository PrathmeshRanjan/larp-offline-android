# Larp · Offline Android Speech Lab

> This repository is a standalone engineering showcase. The official Larp product lives in a separate private repository.

**From a spoken request to a notification, with the phone in airplane mode.**

Larp is a phone-first personal AI prototype. This public lab takes a short
English, Hindi, or Hinglish utterance, transcribes it on the Android CPU, and
shows a reminder with the words it actually heard. The user decides whether to
approve it. An approved reminder can survive a reboot and deliver after first
unlock.

> “Remind me to call the office in five minutes.”

~~~mermaid
flowchart LR
  A["Phone mic or synthetic WAV"] --> B["16 kHz PCM + capture clock"]
  B --> C["Tara INT8 or Maya INT8"]
  C --> D["Local transcript + source quote"]
  D --> E["Rule-based proposal"]
  E --> F{"User review"}
  F -->|Approve| G["Persist effect + arm Android alarm"]
  F -->|Reject| H["Persist decision"]
  G --> I["Restore after reboot on first unlock"]
  G --> J["One notification for the effect"]
  I --> J
~~~

The Flutter demo uses a deterministic reminder policy. A separate native
Android lab runs the same speech engines and experiments with
**Qwen3-4B Q4_K_M** via llama.cpp. It constrains generation with a JSON grammar,
checks the quote and ownership, and resolves relative time against the saved
capture clock. Both paths require explicit approval before scheduling.

## What we measured on the Motorola Edge 40

| Result | Evidence |
| --- | --- |
| **19 speech configurations** | 15 offline replay clips spanning Indian English, Hindi, Hinglish, a noisy repeat, and two non-speech controls |
| **9.2% overall WER and 7.8% Hinglish WER** | Tara Q5_1 after script and accent folding, with every critical detail intact on 7/10 action clips |
| **11.17 s vs 48.41 s** | Maya INT8 vs Tara INT8 on the same synthetic five-minute reminder WAV, including fresh model load |
| **763 ms to store the proposal** | Rule execution and proposal publication after Tara INT8 finished a separate 5.36-second phone-mic clip. The speech runner took 50.22 s. |
| **One approved effect through restart** | The phone-mic test verified local delivery after force-stop and relaunch. Separate saved-audio tests verified rearming after reboot and first unlock. |

[Full scorecard, model inventory and device observations](benchmarks/README.md)

![Scatter plot of word error rate and fresh-process latency for 19 STT configurations on the Edge 40](benchmarks/stt-edge40.png)

Transcript accuracy alone hid the costliest errors. Both finalist builds
emitted words on both non-speech controls in the original pilot. In a later
synthetic case, Tara heard “Rear” for “Riya.” The proposal preserved the quote
and the exact two-hour delay, but the recipient was wrong. We checked the
recipient and time separately, and kept approval between the model and the
alarm. The 19-way pilot used one speaker. The timings are fresh-process
measurements on one handset. Sustained thermals, battery life, and accuracy
across speakers remain open.

## Try it

1. **Run the contract tests** on your machine with Python, a JDK and Flutter.
   They use synthetic fixtures and stand-in recognizer outputs.
2. **Build the Flutter APK** and provision the pinned Tara INT8 weights over USB.
   The Android build uses the ARM64 Sherpa-ONNX runner.
3. Turn on **airplane mode**, turn off Wi-Fi, and replay the bundled WAV
   or record the phrase above through the phone mic. Inspect the source quote
   and due time. Approve the proposal and check the notification.

[Build, model provisioning and acceptance steps](RUNBOOK.md) ·
[Listen to the synthetic fixture](app/tool/larp_stt/qualification/en_five_minutes.wav) ·
[Read the ten fixture transcripts and expectations](app/tool/larp_stt/qualification/cases.json)

## Engineering details

- **Local compute and custody.** Android declares no Internet permission.
  Model files are staged over USB, and inference workers run in the app sandbox.
  Saved audio and receipts go to app-private storage with backup disabled.
  Capture is explicit, foreground-only, and limited to 20 seconds per clip.
- **Retries preserve the evidence.** The recording keeps its original timestamp,
  zone and audio digest. A missing model leaves it pending. Replaying a finalized
  clip reuses the result. Comparing a second model preserves the first
  finalized transcript and review decision.
- **Review controls the side effect.** Flutter persists the review in
  Drift/SQLite. A stable effect ID keys the Android alarm. Android can rearm
  future approved alarms after first unlock, and records expired effects
  as missed. The proposal text alone cannot arm an alarm.

An engineering showcase by **Prathmesh Ranjan and Lakshya**, built on
[Omi](https://github.com/BasedHardware/omi). See [license and upstream credits](NOTICE.md).
