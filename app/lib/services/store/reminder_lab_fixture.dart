import 'package:drift/drift.dart';

import 'larp_store.dart';
import 'reminder_decisions.dart';
import 'local_reminder_producer.dart';

/// Fixed synthetic input shared by the private Android lab and its host test.
abstract final class ReminderLabFixture {
  static const recordingId = 'larp-dev-reminder-fixture';
  static const quote = 'Remind me to call the office in five minutes.';
  // SHA-256 of the canonical synthetic lab fixture, app/test/fixtures/larp-reminder-five-minutes.wav.
  static const audioSha = 'aea8beabde78014e737ad2e6000566c0bb315b41aaa51bf43e761ebbfdb4e2c3';
  static final effectId = ReminderIdentity.effect(ReminderIdentity.evidence(audioSha));

  static Future<void> prepare(LarpStore store, {required int now, required String zone}) async {
    await store.transaction(() async {
      final existing = await (store.select(store.recording)..where((r) => r.id.equals(recordingId))).getSingleOrNull();
      if (existing != null) return; // Replay keeps the original decision and time.
      await store.into(store.recording).insert(RecordingCompanion.insert(
            id: recordingId,
            source: 'fixture',
            startedAtUtc: now,
            clockTrust: const Value('injected_test'),
            codec: 'pcm16',
            sampleRate: 16000,
            status: 'transcribed',
            audioSha256: const Value(audioSha),
            captureZone: Value(zone),
          ));
      await store.into(store.utterance).insert(UtteranceCompanion.insert(
            id: recordingId,
            recordingId: recordingId,
            t0Ms: 0,
            t1Ms: 2853,
            body: quote,
            bodyNorm: quote.toLowerCase(),
            asrModel: const Value('synthetic-transcript/v1'),
            createdAt: now,
          ));
      await store.into(store.episode).insert(EpisodeCompanion.insert(
            id: recordingId,
            recordingId: recordingId,
            startedAtUtc: now,
            endedAtUtc: now + 2853,
            detector: 'fixture',
          ));
      await store
          .into(store.episodeUtterance)
          .insert(EpisodeUtteranceCompanion.insert(episodeId: recordingId, utteranceId: recordingId));
      final proposal = await LocalReminderProducer(store).publishForRecording(
        recordingId,
        nowMs: now,
        allowTestClock: true,
      );
      if (proposal == null) throw StateError('Synthetic transcript did not produce a reminder');
    });
  }
}
