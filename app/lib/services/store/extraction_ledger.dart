import 'dart:convert';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import 'extraction_schema.dart';
import 'larp_store.dart';

/// One extraction attempt set per episode × transcript hash × schema version. The hash is what
/// prevents double-structuring across transcript revisions; attempts cap at [maxAttempts].
class ExtractionLedger {
  ExtractionLedger(this.store);

  final LarpStore store;

  /// Generation attempts before a run is marked `gave_up` and waits for the reader's Retry.
  static const maxAttempts = 5;

  /// sha256 over the current utterances, order-independent, covering id, revision, speaker and text.
  static String inputHash(List<UtteranceData> utterances) {
    final sorted = [...utterances]..sort((a, b) => a.id.compareTo(b.id));
    final bytes = BytesBuilder();
    for (final u in sorted) {
      for (final value in [u.id, '${u.revision}', u.speakerId ?? u.speakerCluster ?? '', u.body.trim()]) {
        final encoded = utf8.encode(value);
        bytes.add(utf8.encode('${encoded.length}\n'));
        bytes.add(encoded);
      }
    }
    return sha256.convert(bytes.takeBytes()).toString();
  }

  static String runId(String episodeId, String inputSha256, int schemaVersion) =>
      '$episodeId:${inputSha256.substring(0, 12)}:v$schemaVersion';

  /// Idempotent: the same episode, hash and schema version always yields the same run.
  Future<ExtractionRunData> enqueue(
      {required String episodeId,
      required String inputSha256,
      int schemaVersion = ExtractionSchema.version,
      required int nowMs}) async {
    final id = runId(episodeId, inputSha256, schemaVersion);
    await store.into(store.extractionRun).insert(
          ExtractionRunCompanion(
            id: Value(id),
            episodeId: Value(episodeId),
            inputSha256: Value(inputSha256),
            schemaVersion: Value(schemaVersion),
            status: const Value('pending'),
            attempts: const Value(0),
            createdAt: Value(nowMs),
          ),
          mode: InsertMode.insertOrIgnore,
        );
    return byId(id);
  }

  Future<ExtractionRunData> byId(String id) =>
      (store.select(store.extractionRun)..where((r) => r.id.equals(id))).getSingle();

  /// Runs the charging job should attempt, oldest first. `done` and `gave_up` never return.
  Future<List<ExtractionRunData>> pendingRuns({int? limit}) {
    final query = store.select(store.extractionRun)
      ..where((r) => r.status.equals('pending'))
      ..orderBy([(r) => OrderingTerm.asc(r.createdAt), (r) => OrderingTerm.asc(r.id)]);
    if (limit != null) query.limit(limit);
    return query.get();
  }

  Future<ExtractionRunData> markStarted(String id, {required String modelId, required int nowMs}) async {
    await (store.update(store.extractionRun)..where((r) => r.id.equals(id)))
        .write(ExtractionRunCompanion(modelId: Value(modelId), startedAt: Value(nowMs)));
    return byId(id);
  }

  Future<ExtractionRunData> markDone(String id, {required int nowMs}) async {
    await (store.update(store.extractionRun)..where((r) => r.id.equals(id))).write(ExtractionRunCompanion(
        status: const Value('done'), reason: const Value(null), finishedAt: Value(nowMs)));
    return byId(id);
  }

  /// [attempted] is true when the model was actually asked (counts toward the cap); a missing
  /// model, thermal or budget refusal only refreshes the reason.
  Future<ExtractionRunData> markFailed(String id,
      {required String reason, required bool attempted, required int nowMs}) async {
    final run = await byId(id);
    final attempts = attempted ? run.attempts + 1 : run.attempts;
    final gaveUp = attempts >= maxAttempts;
    await (store.update(store.extractionRun)..where((r) => r.id.equals(id))).write(ExtractionRunCompanion(
      attempts: Value(attempts),
      status: Value(gaveUp ? 'gave_up' : 'pending'),
      reason: Value(gaveUp ? 'gave_up' : reason),
      finishedAt: Value(nowMs),
    ));
    return byId(id);
  }

  /// The reader asked for another go: clear the counter and queue it again.
  Future<ExtractionRunData> reset(String id, {required int nowMs}) async {
    await (store.update(store.extractionRun)..where((r) => r.id.equals(id))).write(ExtractionRunCompanion(
      attempts: const Value(0),
      status: const Value('pending'),
      reason: const Value('retry_requested'),
      finishedAt: Value(nowMs),
    ));
    return byId(id);
  }
}
