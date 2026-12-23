import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';

part 'larp_store.g.dart';

/// The on-phone store: recordings, utterances, boundaries, proposals and effects.
///
/// Schema lives in `larp.drift`. Opened once per process by the composition root; tests use
/// [LarpStore.inMemory]. Nothing in here ever talks to a network.
@DriftDatabase(include: {'larp.drift'})
class LarpStore extends _$LarpStore {
  LarpStore(super.executor);

  LarpStore.inMemory() : super(NativeDatabase.memory());

  /// A file-backed store in WAL mode. The caller picks an app-private, backup-excluded directory.
  LarpStore.open(File file) : super(NativeDatabase.createInBackground(file));

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await transaction(() async {
              await m.addColumn(recording, recording.audioSha256);
              await m.addColumn(recording, recording.captureZone);
              await m.addColumn(proposal, proposal.reviewedRevision);
              await m.addColumn(proposal, proposal.approvedAtUtc);
              await m.addColumn(proposal, proposal.approvedZone);
            });
          }
        },
        beforeOpen: (details) async {
          await customStatement('PRAGMA foreign_keys = ON');
          await customStatement('PRAGMA journal_mode = WAL');
          // The UI engine and the headless worker each hold a connection; wait instead of failing.
          await customStatement('PRAGMA busy_timeout = 5000');
        },
      );
}
