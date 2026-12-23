import 'dart:io';

import 'package:drift/drift.dart';
import 'package:flutter/services.dart';

import '../on_device/saved_local_speech.dart';
import 'larp_store.dart';

/// A finalized clip in the Android lab's backup-excluded capture journal.
class LabPhoneClip {
  LabPhoneClip(Map<Object?, Object?> receipt)
      : id = receipt['id'] as String,
        file = File(receipt['path'] as String),
        digest = receipt['digest'] as String,
        startedAt = receipt['startedAt'] as int,
        zone = receipt['zone'] as String,
        interrupted = receipt['interrupted'] as bool;

  final String id;
  final File file;
  final String digest;
  final int startedAt;
  final String zone;
  final bool interrupted;

  Future<void> finalizeIn(LarpStore store) async {
    if (interrupted) throw StateError('Interrupted audio cannot produce a reminder');
    final wave = await SavedSpeechWave.open(file);
    if (digest != wave.digest || startedAt <= 0 || zone.isEmpty) {
      throw const FormatException('Invalid phone capture provenance');
    }
    await store.into(store.recording).insert(
          RecordingCompanion.insert(
            id: id,
            source: 'phone_mic',
            startedAtUtc: startedAt,
            clockTrust: const Value('device'),
            codec: 'pcm16',
            sampleRate: 16000,
            durationMs: Value(wave.durationMs),
            status: 'finalized',
            audioSha256: Value(digest),
            captureZone: Value(zone),
          ),
          mode: InsertMode.insertOrIgnore,
        );
  }
}

class LabPhoneCapture {
  const LabPhoneCapture();

  static const _channel = MethodChannel('ai.larp/phone_capture');

  Future<LabPhoneClip> start() async {
    final receipt = await _channel.invokeMapMethod<Object?, Object?>('start');
    if (receipt == null) throw StateError('Missing capture receipt');
    return LabPhoneClip(receipt);
  }

  Future<void> stop() => _channel.invokeMethod<void>('stop');

  Future<List<LabPhoneClip>> list() async {
    final receipts = await _channel.invokeListMethod<Map<Object?, Object?>>('list') ?? [];
    return receipts.map(LabPhoneClip.new).toList();
  }
}
