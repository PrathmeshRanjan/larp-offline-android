# Offline model evaluation

The measurements below come from the original Larp Android lab runs. The
public repo ships newly synthesized WAVs that exercise the same contracts.
The original recordings and individual transcript outputs were kept private.

## Speech-to-text pilot

The Motorola Edge 40 had 8 GB RAM and ran Android 15. All inference ran on
the phone in airplane mode with Wi-Fi off. The host staged files and collected
results over USB. Each clip started a fresh worker and included model loading.
The 15 clips comprised 12 distinct spoken samples from one speaker, one noisy
repeat, and two non-speech controls. All 19 configurations attempted them.
Whisper Small and Bodhan Flex each had one failed run.

**Action pass** means every required element survived in the transcript for a
given clip. **Folded WER** uses transliteration and accent folding. It can
still penalize digits, phonetic spelling, or transliteration choices.
**Median** describes successful speech runs, including model load.
**False words** counts non-speech controls that returned words.

| STT configuration | Action pass | Folded WER | Median | False words |
| --- | ---: | ---: | ---: | ---: |
| Trelis Tara Q5_1 Android lab build | 7/10 | 9.2% | 48.63 s | 2/2 |
| Maya Transcribe INT8 lab export | 5/10 | 22.9% | 24.00 s | 2/2 |
| Oriserve Apex INT8 | 5/10 | 47.8% | 25.72 s | 2/2 |
| Nemotron 3.5 ASR Streaming 0.6B INT8 | 4/10 | 37.2% | 11.06 s | 0/2 |
| IndicConformer 120M Hindi INT8 | 4/10 | 44.0% | 3.03 s | 1/2 |
| IndicConformer 600M Hindi INT8 | 4/10 | 45.7% | 8.55 s | 1/2 |
| Oriserve Swift Q5_1 | 4/10 | 50.5% | 7.09 s | 2/2 |
| Whisper Small multilingual Q5_1 | 3/10 | 55.6% | 51.48 s | 1/2 |
| Qwen3-ASR-0.6B INT8 | 2/10 | 27.0% | 19.71 s | 0/2 |
| Shruti INT4 | 2/10 | 27.3% | 0.54 s | 2/2 |
| Meta Omnilingual ASR CTC 300M INT8 | 2/10 | 43.7% | 6.88 s | 0/2 |
| Srota Qwen3-ASR 0.6B INT8 lab export | 2/10 | 54.3% | 23.74 s | 2/2 |
| Bodhan Indic-Transcribe Core INT8 | 2/10 | 56.3% | 34.11 s | 2/2 |
| Vosk Small Hindi 0.22 | 2/10 | 56.7% | 9.70 s | 0/2 |
| Whisper Base multilingual Q5_1 | 2/10 | 74.4% | 11.46 s | 0/2 |
| AksharSTT v4 INT4 | 1/10 | 26.6% | 0.51 s | 2/2 |
| Bodhan Indic-Transcribe Flex INT8 | 1/10 | 53.6% | 35.98 s | 2/2 |
| Whisper Tiny multilingual | 1/10 | 76.8% | 7.48 s | 1/2 |
| Swanada Mobile INT8 | 0/10 | 86.7% | 11.29 s | 1/2 |

The table sorts by action pass, then folded WER for ties. Tara Q5_1 led on
action details and overall WER. Maya tied Apex on actions and had lower overall
WER with a lower median replay time. IndicConformer 120M was much faster
and reached 4.2% folded WER on the Hindi subset with its Hindi head. Its
88.4% English WER limited its use for mixed-language capture. Some runtimes
used fixed language settings, so this measures end-to-end lab configurations
with their actual language and script choices.

The CSV includes strict WER, per-language WER where available, observed peak
memory and run failures. The protocol explains the transcript and latency
denominators. The scores combine different checkpoint, quantization and
runtime choices. [Machine-readable scorecard](stt-edge40.csv) · [Original methodology](stt-method.txt)

## Later experiment with the integrated speech builds

On the same Edge 40, the Flutter lab used the Sherpa-ONNX **Tara INT8** build
and **Maya INT8** lab export against an identical synthetic WAV. The recording
asked for a reminder five minutes in the future. This table measures one clip.

| Model | Recognizer load | Inference | Runner wall | Result |
| --- | ---: | ---: | ---: | --- |
| Tara INT8 | 16.759 s | 30.331 s | 48.405 s | Preserved the reference sentence |
| Maya INT8 | 8.524 s | 1.964 s | 11.166 s | Preserved action and delay, misspelled “remind” |

The pilot Tara Q5_1 used whisper.cpp with a mixed-code token. Sherpa's Tara INT8
uses a different export and romanizes Devanagari after inference. Its 48.405 s
smoke run cannot be used as a pilot median. The subsequent 5.36-second live
phone-mic test used Tara INT8 with 18.34 s model load, 31.11 s inference and
50.22 s overall runner time. The Flutter rule and proposal write took 763 ms.

The full flow recorded the capture clock, proposed exactly capture plus five
minutes, armed one alarm after approval, preserved that effect after
force-stop/relaunch, and observed one delivery before testing a separate
rejection. Tests also retried a missing-tokenizer clip against its saved bytes
and kept an interrupted recording out of the proposal path. A separate
full Flutter APK test restored a future approval after a physical reboot and
first unlock without opening the activity.

## On-device reasoning and reminder extraction

**Qwen3-4B Q4_K_M** was the reasoning model evaluated in the native reminder
lane. It ran on Android CPU through llama.cpp b12927 with four threads, an
output grammar, greedy decoding and a 2,048-token context. The deterministic
Flutter rule producer is the comparison implementation. Qwen3-ASR-0.6B in the
speech table is a separate ASR checkpoint.

| Device and case | STT runner | Qwen runner | Observed outcome |
| --- | ---: | ---: | --- |
| Edge 40 · English action with name and relative delay, airplane mode | Tara INT8 48.45 s | 50.77 s | Correct relative time, wrong name propagated from STT |
| Edge 40 · reported speech, airplane mode | Tara INT8 | — | Qwen returned other-owner abstention, with no scheduled time |
| Nothing A142 · synthetic Hindi medicine request | Tara INT8 74.10 s | 84.09 s | Correct action and two-hour delay in a local smoke run with radios available |

These are individual, load-inclusive smoke measurements. The recorded runs
supply no population-level Qwen precision, recall, throughput or memory result.
The [12-case structuring manifest](../app/tool/larp_stt/benchmark/cases.json)
and [receipt scorer](../app/tool/larp_stt/benchmark/score.py) are available
to run a paired evaluation. They check self ownership, the due instant,
grounding in the transcript, abstention, and whether work is still pending.
The bundled Flutter WAV manifest checks the Flutter rules separately and
expects abstention for some cases that the Qwen protocol asks a model to solve.

## Generate the chart

From the repository root, install Matplotlib in a Python virtual environment
and run:

~~~sh
python benchmarks/plot_stt.py
~~~

## Replay the pre-Qwen rule baseline

The historic Java rule only handles medicine reminders. Run it on supplied
transcripts to compare against the Qwen experiment without mixing speech
recognition error into the extraction check.

~~~sh
baseline_dir=$(mktemp -d)
javac -d "$baseline_dir" app/tool/larp_stt/benchmark/{ReminderPolicy,RuleBaseline}.java
java -cp "$baseline_dir" ai.larp.sttlab.RuleBaseline \
  1796373600000 "Do ghante baad dawai leni hai"
~~~
