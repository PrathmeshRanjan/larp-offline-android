import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import 'larp_store.dart';

/// Draft v0 identity helpers for the phone-mic reminder workflow.
abstract final class ReminderIdentity {
  static final _digest = RegExp(r'^[a-f0-9]{64}$');

  static String evidence(String audioSha256) {
    _checkDigest(audioSha256);
    return _hash(['larp-evidence/v1', audioSha256]);
  }

  static String proposal(
    String evidenceId,
    int revision,
    String structurerBuild,
    int structurerVersion,
  ) {
    _checkDigest(evidenceId);
    if (revision < 1 ||
        structurerVersion < 1 ||
        structurerBuild.isEmpty ||
        structurerBuild.contains('\n') ||
        structurerBuild.contains('\r')) {
      throw const FormatException('Invalid reminder proposal identity');
    }
    return _hash([
      'larp-proposal/v1',
      evidenceId,
      '$revision',
      structurerBuild,
      '$structurerVersion',
    ]);
  }

  static String effect(String evidenceId) {
    _checkDigest(evidenceId);
    return _hash(['larp-effect/v1', 'reminder', evidenceId, '0']);
  }

  static String _hash(List<String> parts) => sha256.convert(utf8.encode(parts.join('\n'))).toString();

  static void _checkDigest(String id) {
    if (id.length != 64 || !_digest.hasMatch(id)) {
      throw const FormatException('Expected a lowercase SHA-256 identity');
    }
  }
}

class ReminderDecisionResult {
  const ReminderDecisionResult(this.proposal, this.effect);

  final ProposalData proposal;
  final EffectData? effect;
}

/// Stores an immutable decision and its Android effect in the same transaction.
class ReminderDecisions {
  ReminderDecisions(this.store, {this.allowTestClock = false});

  final LarpStore store;
  final bool allowTestClock;
  static const adapter = 'reminder';

  Future<ReminderDecisionResult> decide({
    required String proposalId,
    required int reviewedRevision,
    required int nowMs,
    int? approvedAtMs,
    String? approvedZone,
  }) =>
      store.transaction(() async {
        final proposal = await (store.select(store.proposal)
              ..where((p) => p.id.equals(proposalId) & p.kind.equals(adapter)))
            .getSingle();
        final payload = Map<String, dynamic>.from(
          jsonDecode(proposal.payload) as Map,
        );
        final evidenceId = payload['evidence_id'] as String;
        final revision = payload['evidence_revision'] as int;
        final effectId = ReminderIdentity.effect(evidenceId);
        if (proposal.dedupeKey != effectId ||
            proposalId !=
                ReminderIdentity.proposal(
                  evidenceId,
                  revision,
                  payload['structurer_build'] as String,
                  payload['structurer_version'] as int,
                )) {
          throw StateError('Reminder proposal identity mismatch');
        }

        final prior = await (store.select(store.proposal)
              ..where(
                (p) =>
                    p.kind.equals(adapter) &
                    p.dedupeKey.equals(effectId) &
                    p.status.isIn(['accepted', 'edited', 'rejected']),
              ))
            .getSingleOrNull();
        if (prior != null) return _result(prior, effectId);

        if (proposal.status != 'proposed' || reviewedRevision != revision) {
          throw StateError('Reminder review is no longer current');
        }
        final sourcesQuery = store.select(store.proposalEvidence).join([
          innerJoin(
            store.utterance,
            store.utterance.id.equalsExp(store.proposalEvidence.utteranceId),
          ),
        ])
          ..where(store.proposalEvidence.proposalId.equals(proposalId));
        final sources = await sourcesQuery.get();
        if (sources.length != 1) throw StateError('A reminder needs exactly one source');
        final link = sources.single.readTable(store.proposalEvidence);
        final source = sources.single.readTable(store.utterance);
        final quote = payload['quote'];
        if (link.revision != revision ||
            source.revision != revision ||
            source.supersededBy != null ||
            source.asrModel == null ||
            source.asrModel != payload['stt_build'] ||
            quote is! String ||
            quote.isEmpty ||
            !source.body.contains(quote)) {
          throw StateError(
            'Reminder source no longer matches the reviewed evidence',
          );
        }

        final approved = approvedAtMs != null;
        if (approvedAtMs != null) {
          final recording = await (store.select(
            store.recording,
          )..where((r) => r.id.equals(source.recordingId)))
              .getSingle();
          final hasDeviceClock = recording.source == 'phone_mic' && recording.clockTrust == 'device';
          final hasTestClock =
              allowTestClock && recording.source == 'fixture' && recording.clockTrust == 'injected_test';
          final audioSha = recording.audioSha256;
          if ((!hasDeviceClock && !hasTestClock) ||
              audioSha == null ||
              ReminderIdentity.evidence(audioSha) != evidenceId ||
              recording.captureZone == null ||
              recording.captureZone != payload['suggested_zone'] ||
              recording.clockTrust != payload['capture_clock'] ||
              approvedAtMs <= nowMs ||
              approvedZone == null ||
              approvedZone.isEmpty ||
              !_validText(payload['title'], 40) ||
              !_validText(payload['action'], 120)) {
            throw StateError(
              'Approval requires trusted capture and a future reminder time',
            );
          }
        }
        final status = approved
            ? (approvedAtMs == payload['suggested_at_utc_ms'] && approvedZone == payload['suggested_zone']
                ? 'accepted'
                : 'edited')
            : 'rejected';
        await (store.update(
          store.proposal,
        )..where((p) => p.id.equals(proposalId)))
            .write(
          ProposalCompanion(
            status: Value(status),
            decidedAt: Value(nowMs),
            reviewedRevision: Value(reviewedRevision),
            approvedAtUtc: Value(approvedAtMs),
            approvedZone: Value(approvedZone),
          ),
        );
        if (approved) {
          await store.into(store.effect).insert(
                EffectCompanion(
                  id: Value(effectId),
                  proposalId: Value(proposalId),
                  adapter: const Value(adapter),
                  requestPayload: Value(
                    jsonEncode({
                      'due_at_utc_ms': approvedAtMs,
                      'title': payload['title'],
                      'action': payload['action'],
                    }),
                  ),
                  status: const Value('approved'),
                  attemptedAt: Value(nowMs),
                ),
              );
        }
        final recorded = await (store.select(
          store.proposal,
        )..where((p) => p.id.equals(proposalId)))
            .getSingle();
        return _result(recorded, effectId);
      });

  static bool _validText(Object? value, int limit) =>
      value is String && value.trim().isNotEmpty && value.runes.length <= limit;

  Future<ReminderDecisionResult> _result(
    ProposalData proposal,
    String effectId,
  ) async {
    final effect = await (store.select(store.effect)..where((e) => e.id.equals(effectId) & e.adapter.equals(adapter)))
        .getSingleOrNull();
    return ReminderDecisionResult(proposal, effect);
  }
}
