import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import 'larp_store.dart';
import 'local_reminder_producer.dart';
import 'reminder_decisions.dart';

/// Imports a result from the debug-only Android replay harness. Live capture uses its own custody path.
class ReminderLabReplay {
  ReminderLabReplay._(this._data);

  final Map<String, Object?> _data;
  static final _digest = RegExp(r'^[a-f0-9]{64}$');
  static const _maxWaveBytes = 44 + 20 * 16000 * 2;

  String get audioSha => _data['audio_sha256'] as String;
  String get model => _data['model'] as String;
  String get modelBuild => _data['model_build'] as String;
  String get pendingReason => _data['pending_reason'] as String;
  String get text => _data['text'] as String;
  int get start => _data['started_at_utc_ms'] as int;
  int get duration => _data['duration_ms'] as int;
  String get zone => _data['capture_zone'] as String;
  int get runnerMs => _data['runner_ms'] as int;
  int get loadMs => _data['model_load_ms'] as int;
  int get decodeMs => _data['inference_ms'] as int;
  bool get reused => _data['reused'] as bool;
  String get effectId => ReminderIdentity.effect(ReminderIdentity.evidence(audioSha));

  static Future<ReminderLabReplay> read(Directory inbox) async {
    final file = File('${inbox.path}/receipt.json');
    if (!await file.exists() || await file.length() > 16000) throw const FormatException('Missing replay receipt');
    final data = jsonDecode(await file.readAsString());
    if (data
        case {
          'version': 1,
          'audio_sha256': final String audio,
          'started_at_utc_ms': final int start,
          'capture_zone': final String zone,
          'duration_ms': final int duration,
          'model': 'tara' || 'maya',
          'model_build': final String build,
          'pending_reason': '' || 'missing' || 'timeout' || 'model' || 'interrupted',
          'text': String(),
          'runner_ms': int(),
          'model_load_ms': int(),
          'inference_ms': int(),
          'reused': bool(),
        }
        when audio.length == 64 &&
            _digest.hasMatch(audio) &&
            build.length == 64 &&
            _digest.hasMatch(build) &&
            start > 0 &&
            zone.isNotEmpty &&
            duration > 0 &&
            duration <= 20000) {
      final wave = File('${inbox.path}/$audio.wav');
      if (!await wave.exists() || await wave.length() > _maxWaveBytes) throw const FormatException('Missing WAV');
      final bytes = await wave.readAsBytes();
      final header = ByteData.sublistView(bytes);
      if (bytes.length <= 44 ||
          (bytes.length - 44) * 1000 ~/ 32000 != duration ||
          header.getUint32(24, Endian.little) != 16000 ||
          sha256.convert(bytes).toString() != audio) {
        throw const FormatException('WAV does not match the replay receipt');
      }
      return ReminderLabReplay._(Map<String, Object?>.from(data));
    }
    throw const FormatException('Invalid replay receipt');
  }

  Future<({String state, int? proposalMs})> apply(
    LarpStore store, {
    required int now,
  }) async {
    final id = 'larp-dev-replay-$audioSha';
    final state = await store.transaction(() async {
      final query = store.select(store.recording)..where((row) => row.id.equals(id));
      final prior = await query.getSingleOrNull();
      if (start > now || (prior != null && (prior.startedAtUtc != start || prior.captureZone != zone))) {
        throw const FormatException('Replay capture clock changed');
      }
      if (prior == null) {
        await store.into(store.recording).insert(RecordingCompanion.insert(
              id: id,
              source: 'fixture',
              startedAtUtc: start,
              clockTrust: const Value('injected_test'),
              codec: 'pcm16',
              sampleRate: 16000,
              durationMs: Value(duration),
              status: 'finalized',
              audioSha256: Value(audioSha),
              captureZone: Value(zone),
            ));
      }
      if (pendingReason.isNotEmpty) return 'pending';
      if (prior?.status == 'transcribed') {
        final finalized = await (store.select(store.utterance)..where((row) => row.id.equals(id))).getSingleOrNull();
        return finalized?.asrModel == modelBuild && finalized?.body == text ? 'ready' : 'comparison';
      }
      await (store.update(store.recording)..where((row) => row.id.equals(id)))
          .write(const RecordingCompanion(status: Value('transcribed')));
      if (text.isEmpty) return 'quiet';
      await store.into(store.utterance).insert(UtteranceCompanion.insert(
            id: id,
            recordingId: id,
            t0Ms: 0,
            t1Ms: duration,
            body: text,
            bodyNorm: text.toLowerCase(),
            asrModel: Value(modelBuild),
            createdAt: now,
          ));
      await store.into(store.episode).insert(EpisodeCompanion.insert(
            id: id,
            recordingId: id,
            startedAtUtc: start,
            endedAtUtc: start + duration,
            detector: 'fixture',
          ));
      await store.into(store.episodeUtterance).insert(EpisodeUtteranceCompanion.insert(episodeId: id, utteranceId: id));
      return 'ready';
    });
    if (state != 'ready') return (state: state, proposalMs: null);
    final timer = Stopwatch()..start();
    await LocalReminderProducer(store).publishForRecording(id, nowMs: now, allowTestClock: true);
    return (state: state, proposalMs: timer.elapsedMilliseconds);
  }
}
