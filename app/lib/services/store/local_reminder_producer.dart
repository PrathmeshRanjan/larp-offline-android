import 'package:drift/drift.dart';
import 'package:timezone/data/latest.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import 'extraction_ledger.dart';
import 'larp_store.dart';
import 'local_reminder_rules.dart';
import 'reminder_decisions.dart';
import 'reminder_proposals.dart';

/// Runs against a durable finalized transcript. A caller can retry the same recording after
/// capture provenance becomes available. The producer publishes suggestions through the store.
class LocalReminderProducer {
  LocalReminderProducer(this.store);

  final LarpStore store;
  static final _sha256 = RegExp(r'^[a-f0-9]{64}$');
  static final _zones = () {
    // UTC arithmetic handles relative delays. The zone is validated for provenance and review.
    if (tz.timeZoneDatabase.locations.isEmpty) tzdata.initializeTimeZones();
    return tz.timeZoneDatabase.locations;
  }();

  Future<String?> publishForRecording(String recordingId, {required int nowMs, bool allowTestClock = false}) =>
      store.transaction(() async {
        final recording =
            await (store.select(store.recording)..where((r) => r.id.equals(recordingId))).getSingleOrNull();
        if (recording == null) return null;

        final phone = recording.source == 'phone_mic' && recording.clockTrust == 'device';
        final fixture = allowTestClock && recording.source == 'fixture' && recording.clockTrust == 'injected_test';
        final hash = recording.audioSha256;
        final zone = recording.captureZone;
        if ((!phone && !fixture) ||
            recording.status != 'transcribed' ||
            hash == null ||
            hash.length != 64 ||
            !_sha256.hasMatch(hash) ||
            zone == null ||
            !_zones.containsKey(zone == 'Asia/Calcutta' ? 'Asia/Kolkata' : zone) ||
            recording.startedAtUtc <= 0 ||
            recording.startedAtUtc > nowMs) {
          return null;
        }

        final utterances = await (store.select(store.utterance)
              ..where((u) => u.recordingId.equals(recordingId) & u.supersededBy.isNull())
              ..limit(2))
            .get();
        final source = utterances.length == 1 ? utterances.single : null;
        final candidate =
            source == null || (source.asrModel?.trim().isEmpty ?? true) ? null : LocalReminderRules.parse(source.body);
        final due = candidate == null ? null : recording.startedAtUtc + candidate.minutes * 60000;
        if (source == null || candidate == null || due == null || due <= nowMs) {
          // A correction that no longer qualifies must remove the open card. Keep all decisions.
          final episodes = store.selectOnly(store.episode)
            ..addColumns([store.episode.id])
            ..where(store.episode.recordingId.equals(recordingId));
          await (store.delete(store.proposal)
                ..where((p) =>
                    p.kind.equals(ReminderDecisions.adapter) &
                    p.status.equals('proposed') &
                    p.episodeId.isInQuery(episodes)))
              .go();
          return null;
        }

        final link = await (store.select(store.episodeUtterance)..where((link) => link.utteranceId.equals(source.id)))
            .getSingleOrNull();
        if (link == null) return null;
        final run = await ExtractionLedger(store).enqueue(
          episodeId: link.episodeId,
          inputSha256: ExtractionLedger.inputHash([source]),
          nowMs: nowMs,
        );
        return ReminderProposals(store).publish(
          runId: run.id,
          utteranceId: source.id,
          structurerBuild: LocalReminderRules.build,
          structurerVersion: LocalReminderRules.version,
          title: candidate.action,
          action: candidate.action,
          quote: source.body,
          suggestedAtMs: due,
          nowMs: nowMs,
        );
      });
}
