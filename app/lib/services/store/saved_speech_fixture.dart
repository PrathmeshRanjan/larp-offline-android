import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';

import '../on_device/android_saved_speech.dart';
import '../on_device/saved_local_speech.dart';
import 'larp_store.dart';

/// Stages bundled synthetic fixtures in the same private store used by the lab's review page.
class SavedSpeechFixtures {
  SavedSpeechFixtures(this.directory, this.cases);

  final Directory directory;
  final List<({String id, String label, String sha256})> cases;

  static Future<SavedSpeechFixtures?> load() async {
    try {
      const channel = AndroidSavedSpeech.channel;
      final root = await channel.invokeMethod<String>('filesDirectory');
      final manifest = await channel.invokeMethod<String>('fixtures');
      if (root == null || manifest == null) return null;
      final rows = (jsonDecode(manifest) as List).cast<Map<String, dynamic>>();
      return SavedSpeechFixtures(
        Directory(root),
        rows
            .map((row) => (id: row['id'] as String, label: row['label'] as String, sha256: row['sha256'] as String))
            .toList(),
      );
    } on MissingPluginException {
      return null;
    }
  }

  Future<({File file, String recordingId, String digest})> prepare(
    LarpStore store,
    String caseId, {
    required int captureTime,
    required String zone,
  }) async {
    final expected = cases.singleWhere((entry) => entry.id == caseId);
    final bytes = await AndroidSavedSpeech.channel.invokeMethod<Uint8List>('fixture', caseId);
    if (bytes == null) throw const FormatException('Missing lab fixture');
    final wave = SavedSpeechWave(bytes);
    final digest = wave.digest;
    if (digest != expected.sha256) throw const FormatException('Invalid lab fixture digest');
    final folder = Directory('${directory.path}/saved-speech-fixtures');
    await folder.create(recursive: true);
    final file = File('${folder.path}/$digest.wav');
    if (!await file.exists()) {
      final staging = await folder.createTemp('write-');
      try {
        final pending = File('${staging.path}/fixture.wav');
        await pending.writeAsBytes(bytes, flush: true);
        await pending.rename(file.path);
      } finally {
        await staging.delete(recursive: true);
      }
    }
    final id = 'speech-fixture-$digest';
    await store.into(store.recording).insert(
          RecordingCompanion.insert(
            id: id,
            source: 'fixture',
            startedAtUtc: captureTime,
            clockTrust: const Value('injected_test'),
            codec: 'pcm16',
            sampleRate: 16000,
            durationMs: Value(wave.durationMs),
            status: 'finalized',
            audioSha256: Value(digest),
            captureZone: Value(zone),
          ),
          mode: InsertMode.insertOrIgnore,
        );
    return (file: file, recordingId: id, digest: digest);
  }
}
