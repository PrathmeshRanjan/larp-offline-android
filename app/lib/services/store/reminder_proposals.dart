import 'dart:convert';

import 'package:drift/drift.dart';

import 'larp_store.dart';
import 'reminder_decisions.dart';

/// Persists the validated handoff from a local reminder structurer. The recording
/// and finalized utterance are the authority for clock provenance and evidence.
class ReminderProposals {
  ReminderProposals(this.store);

  final LarpStore store;

  Future<String?> publish({
    required String runId,
    required String utteranceId,
    required String structurerBuild,
    required int structurerVersion,
    required String title,
    required String action,
    required String quote,
    required int suggestedAtMs,
    required int nowMs,
  }) =>
      store.transaction(() async {
        final run = await (store.select(store.extractionRun)..where((r) => r.id.equals(runId))).getSingle();
        final joins = store.select(store.utterance).join([
          innerJoin(store.recording, store.recording.id.equalsExp(store.utterance.recordingId)),
          innerJoin(store.episodeUtterance, store.episodeUtterance.utteranceId.equalsExp(store.utterance.id)),
        ])
          ..where(store.utterance.id.equals(utteranceId) &
              store.episodeUtterance.episodeId.equals(run.episodeId) &
              store.utterance.supersededBy.isNull());
        final joined = await joins.getSingleOrNull();
        if (joined == null) return null;
        final source = joined.readTable(store.utterance);
        final recording = joined.readTable(store.recording);
        final hash = recording.audioSha256;
        final zone = recording.captureZone;
        if (hash == null ||
            zone == null ||
            zone.isEmpty ||
            (recording.source != 'phone_mic' || recording.clockTrust != 'device') &&
                (recording.source != 'fixture' || recording.clockTrust != 'injected_test') ||
            source.asrModel == null ||
            quote.trim().isEmpty ||
            !source.body.contains(quote) ||
            title.trim().isEmpty ||
            title.runes.length > 40 ||
            action.trim().isEmpty ||
            action.runes.length > 120 ||
            suggestedAtMs <= recording.startedAtUtc ||
            suggestedAtMs <= nowMs) {
          return null;
        }
        final evidence = ReminderIdentity.evidence(hash);
        final id = ReminderIdentity.proposal(evidence, source.revision, structurerBuild, structurerVersion);
        final key = ReminderIdentity.effect(evidence);
        final rows = await (store.select(store.proposal)
              ..where((p) => p.kind.equals(ReminderDecisions.adapter) & p.dedupeKey.equals(key)))
            .get();
        if (rows.any((p) => p.status != 'proposed')) return null;
        if (rows.any((p) => p.id == id)) return id;
        if (rows.isNotEmpty) {
          await (store.delete(store.proposal)..where((p) => p.id.isIn(rows.map((p) => p.id)))).go();
        }
        await store.into(store.proposal).insert(ProposalCompanion(
              id: Value(id),
              runId: Value(runId),
              episodeId: Value(run.episodeId),
              kind: const Value(ReminderDecisions.adapter),
              payload: Value(jsonEncode({
                'evidence_id': evidence,
                'evidence_revision': source.revision,
                'stt_build': source.asrModel,
                'structurer_build': structurerBuild,
                'structurer_version': structurerVersion,
                'capture_clock': recording.clockTrust,
                'title': title,
                'action': action,
                'quote': quote,
                'suggested_at_utc_ms': suggestedAtMs,
                'suggested_zone': zone,
              })),
              dedupeKey: Value(key),
              createdAt: Value(nowMs),
            ));
        await store.into(store.proposalEvidence).insert(
            ProposalEvidenceCompanion.insert(proposalId: id, utteranceId: source.id, revision: source.revision));
        return id;
      });
}
