import 'dart:convert';

import 'package:drift/drift.dart' hide isNull;
import 'package:flutter_test/flutter_test.dart';
import 'package:larp_offline_android/services/store/larp_store.dart';
import 'package:larp_offline_android/services/store/reminder_decisions.dart';

void main() {
  const clock = 1796373600000;
  const due = clock + 7200000;
  const zone = 'Asia/Kolkata';
  const build = 'rules@1';
  const transcript = 'Do ghante baad dawai leni hai';
  final audioSha = List.filled(32, 'ab').join();
  final evidenceId = ReminderIdentity.evidence(audioSha);
  final effectId = ReminderIdentity.effect(evidenceId);
  late LarpStore store;
  late ReminderDecisions decisions;

  Future<String> addProposal(int revision, {String quote = transcript}) async {
    final id = ReminderIdentity.proposal(evidenceId, revision, build, 1);
    final utteranceId = 'source-$revision';
    await store.customStatement(
      'INSERT INTO utterance (id, recording_id, revision, t0_ms, t1_ms, body, body_norm, asr_model, created_at) '
      "VALUES (?, 'recording', ?, 0, 1000, ?, ?, 'test-stt', ?)",
      [utteranceId, revision, transcript, transcript.toLowerCase(), clock],
    );
    await store.into(store.proposal).insert(
          ProposalCompanion(
            id: Value(id),
            runId: const Value('run'),
            episodeId: const Value('episode'),
            kind: const Value('reminder'),
            payload: Value(
              jsonEncode({
                'evidence_id': evidenceId,
                'evidence_revision': revision,
                'structurer_build': build,
                'structurer_version': 1,
                'capture_clock': 'device',
                'stt_build': 'test-stt',
                'suggested_at_utc_ms': due,
                'suggested_zone': zone,
                'quote': quote,
                'title': 'Take medicine',
                'action': 'Take the medicine',
              }),
            ),
            dedupeKey: Value(effectId),
            createdAt: const Value(clock),
          ),
        );
    await store.into(store.proposalEvidence).insert(
          ProposalEvidenceCompanion.insert(
            proposalId: id,
            utteranceId: utteranceId,
            revision: revision,
          ),
        );
    return id;
  }

  setUp(() async {
    store = LarpStore.inMemory();
    decisions = ReminderDecisions(store);
    await store.customStatement(
      'INSERT INTO recording (id, source, started_at_utc, codec, sample_rate, status, audio_sha256, capture_zone) '
      "VALUES ('recording', 'phone_mic', ?, 'pcm16', 16000, 'transcribed', ?, ?)",
      [clock, audioSha, zone],
    );
    await store.customStatement(
      'INSERT INTO episode (id, recording_id, started_at_utc, ended_at_utc, detector) '
      "VALUES ('episode', 'recording', ?, ?, 'silence_gap')",
      [clock, clock + 1000],
    );
    await store.customStatement(
      'INSERT INTO extraction_run (id, episode_id, input_sha256, schema_version, status, created_at) '
      "VALUES ('run', 'episode', ?, 1, 'done', ?)",
      [audioSha, clock],
    );
  });
  tearDown(() => store.close());

  test('identity vectors match the draft newline-delimited SHA-256 format', () {
    expect(
      evidenceId,
      '8eee410b8a346c93fc88e43056a1b99c9ca2e98349d83366d863aae2c202ee40',
    );
    expect(
      effectId,
      '0d8fffb518a27e81b3aaa7176b20d0dd4733c828dd339d52b1ee83183ffa14de',
    );
  });

  test('an edited approval keeps one effect across a repeated decision and a revised proposal', () async {
    final first = await addProposal(1);
    final edited = due + 600000;
    final approved = await decisions.decide(
      proposalId: first,
      reviewedRevision: 1,
      nowMs: clock,
      approvedAtMs: edited,
      approvedZone: zone,
    );
    expect(approved.proposal.status, 'edited');
    expect(approved.effect?.status, 'approved');
    expect(approved.effect?.id, effectId);
    expect(
      jsonDecode(approved.effect!.requestPayload)['due_at_utc_ms'],
      edited,
    );

    final revised = await addProposal(2);
    final replay = await decisions.decide(
      proposalId: revised,
      reviewedRevision: 2,
      nowMs: clock,
      approvedAtMs: due,
      approvedZone: zone,
    );
    expect(replay.proposal.id, first);
    expect(replay.effect?.requestPayload, approved.effect?.requestPayload);
    expect(await store.select(store.effect).get(), hasLength(1));
  });

  test('a decline stays immutable and has no effect', () async {
    final id = await addProposal(1);
    expect(
      (await decisions.decide(
        proposalId: id,
        reviewedRevision: 1,
        nowMs: clock,
      ))
          .proposal
          .status,
      'rejected',
    );
    final later = await decisions.decide(
      proposalId: id,
      reviewedRevision: 1,
      nowMs: clock,
      approvedAtMs: due,
      approvedZone: zone,
    );
    expect(later.proposal.status, 'rejected');
    expect(later.effect, isNull);
    expect(await store.select(store.effect).get(), isEmpty);
  });

  test('a stale revision, a non-verbatim quote and a past approval cannot schedule', () async {
    final id = await addProposal(1);
    final wrongQuote = await addProposal(2, quote: 'hallucinated source');
    await expectLater(
      decisions.decide(
        proposalId: id,
        reviewedRevision: 2,
        nowMs: clock,
        approvedAtMs: due,
        approvedZone: zone,
      ),
      throwsStateError,
    );
    await expectLater(
      decisions.decide(
        proposalId: wrongQuote,
        reviewedRevision: 2,
        nowMs: clock,
        approvedAtMs: due,
        approvedZone: zone,
      ),
      throwsStateError,
    );
    await expectLater(
      decisions.decide(
        proposalId: id,
        reviewedRevision: 1,
        nowMs: due,
        approvedAtMs: due,
        approvedZone: zone,
      ),
      throwsStateError,
    );
    expect(await store.select(store.effect).get(), isEmpty);
  });
}
