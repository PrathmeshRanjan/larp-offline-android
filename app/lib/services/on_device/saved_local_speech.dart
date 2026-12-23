import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import '../store/larp_store.dart';
import '../store/local_reminder_producer.dart';
import '../store/reminder_decisions.dart';

enum SavedSpeechModel { tara, maya }

typedef SpeechDecode = ({
  String text,
  String pendingReason,
  int runnerMs,
  int loadMs,
  int inferenceMs,
});

typedef SavedSpeechResult = ({String state, SpeechDecode? decode, int? proposalMs});

abstract interface class SavedSpeechEngine {
  Future<String> build(SavedSpeechModel model);
  Future<SpeechDecode> decode(SavedSpeechModel model, Uint8List wave);
}

/// Canonical bounded WAV accepted by the pinned offline engines.
class SavedSpeechWave {
  SavedSpeechWave(this.bytes) {
    if (bytes.length <= 44 || bytes.length > maxBytes || bytes.length.isOdd) {
      throw const FormatException('Invalid WAV size');
    }
    final header = ByteData.sublistView(bytes);
    int read32(int offset) => header.getUint32(offset, Endian.little);
    int read16(int offset) => header.getUint16(offset, Endian.little);
    if (read32(0) != 0x46464952 ||
        read32(4) != bytes.length - 8 ||
        read32(8) != 0x45564157 ||
        read32(12) != 0x20746d66 ||
        read32(16) != 16 ||
        read16(20) != 1 ||
        read16(22) != 1 ||
        read32(24) != 16000 ||
        read32(28) != 32000 ||
        read16(32) != 2 ||
        read16(34) != 16 ||
        read32(36) != 0x61746164 ||
        read32(40) != bytes.length - 44) {
      throw const FormatException('Expected canonical mono PCM16 WAV at 16 kHz');
    }
  }

  static const maxBytes = 44 + 20 * 32000;
  final Uint8List bytes;
  String get digest => sha256.convert(bytes).toString();
  int get durationMs => (bytes.length - 44) * 1000 ~/ 32000;

  static Future<SavedSpeechWave> open(File file) async {
    final handle = await file.open();
    try {
      return SavedSpeechWave(await handle.read(maxBytes + 1));
    } finally {
      await handle.close();
    }
  }
}

/// Processes an existing durable recording. Capture and deletion remain with the recording owner.
class SavedLocalSpeech {
  SavedLocalSpeech(this.store, this.engine);

  final LarpStore store;
  final SavedSpeechEngine engine;

  Future<SavedSpeechResult> run(
    String recordingId,
    File file, {
    required SavedSpeechModel model,
    required int Function() nowMs,
    bool allowTestClock = false,
  }) async {
    final original = await _recording(recordingId);
    if (original == null || !_readable(original, nowMs(), allowTestClock)) {
      return (state: 'unavailable', decode: null, proposalMs: null);
    }
    final wave = await SavedSpeechWave.open(file);
    if (original.audioSha256 != wave.digest || original.sampleRate != 16000 || original.durationMs != wave.durationMs) {
      throw const FormatException('WAV does not match recording provenance');
    }

    final build = await engine.build(model);
    if (build.length != 64 || !RegExp(r'^[a-f0-9]{64}$').hasMatch(build)) {
      throw const FormatException('Invalid speech build identity');
    }
    final prior = await _utterance(recordingId);
    final cached = original.status == 'transcribed' && (prior == null || prior.asrModel == build);
    final decode = cached ? null : await engine.decode(model, wave.bytes);

    return store.transaction(() async {
      final current = await _recording(recordingId);
      if (current == null ||
          !_readable(current, nowMs(), allowTestClock) ||
          current.deletionEpoch != original.deletionEpoch ||
          current.audioSha256 != original.audioSha256 ||
          current.startedAtUtc != original.startedAtUtc ||
          current.captureZone != original.captureZone ||
          current.clockTrust != original.clockTrust ||
          current.source != original.source ||
          current.durationMs != original.durationMs ||
          current.sampleRate != original.sampleRate) {
        return (state: 'unavailable', decode: null, proposalMs: null);
      }
      if (decode != null && decode.pendingReason.isNotEmpty) {
        return (state: 'pending', decode: decode, proposalMs: null);
      }

      if (current.status == 'transcribed') {
        final finalized = await _utterance(recordingId);
        if (finalized == null) return (state: 'quiet', decode: null, proposalMs: null);
        if (finalized.asrModel != build) return (state: 'comparison', decode: decode, proposalMs: null);
      } else {
        if (decode == null) return (state: 'unavailable', decode: null, proposalMs: null);
        await _writeFinal(current, build, decode.text, nowMs());
        if (decode.text.isEmpty) return (state: 'quiet', decode: decode, proposalMs: null);
      }

      final timer = Stopwatch()..start();
      final proposal = await LocalReminderProducer(store).publishForRecording(
        recordingId,
        nowMs: nowMs(),
        allowTestClock: allowTestClock,
      );
      return (state: proposal == null ? 'noProposal' : 'review', decode: decode, proposalMs: timer.elapsedMilliseconds);
    });
  }

  bool _readable(RecordingData row, int now, bool allowTestClock) {
    final capture = row.source == 'phone_mic' && row.clockTrust == 'device';
    final fixture = allowTestClock && row.source == 'fixture' && row.clockTrust == 'injected_test';
    return (capture || fixture) &&
        (row.status == 'finalized' || row.status == 'transcribed') &&
        row.startedAtUtc > 0 &&
        row.startedAtUtc <= now &&
        row.captureZone?.isNotEmpty == true;
  }

  Future<RecordingData?> _recording(String id) =>
      (store.select(store.recording)..where((row) => row.id.equals(id))).getSingleOrNull();

  Future<UtteranceData?> _utterance(String id) => (store.select(store.utterance)
        ..where((row) => row.recordingId.equals(id) & row.supersededBy.isNull())
        ..orderBy([(row) => OrderingTerm.asc(row.t0Ms), (row) => OrderingTerm.asc(row.id)])
        ..limit(1))
      .getSingleOrNull();

  Future<void> _writeFinal(RecordingData recording, String build, String text, int now) async {
    final id = 'saved-speech-${recording.id}';
    final duration = recording.durationMs!;
    await (store.update(store.recording)..where((row) => row.id.equals(recording.id)))
        .write(const RecordingCompanion(status: Value('transcribed')));
    if (text.isEmpty) return;
    await store.into(store.utterance).insert(UtteranceCompanion.insert(
          id: id,
          recordingId: recording.id,
          t0Ms: 0,
          t1Ms: duration,
          body: text,
          bodyNorm: text.toLowerCase(),
          asrModel: Value(build),
          createdAt: now,
        ));
    await store.into(store.episode).insert(EpisodeCompanion.insert(
          id: id,
          recordingId: recording.id,
          startedAtUtc: recording.startedAtUtc,
          endedAtUtc: recording.startedAtUtc + duration,
          detector: 'saved_speech',
        ));
    await store.into(store.episodeUtterance).insert(
          EpisodeUtteranceCompanion.insert(episodeId: id, utteranceId: id),
        );
  }

  static String effectId(String audioSha256) => ReminderIdentity.effect(ReminderIdentity.evidence(audioSha256));
}
