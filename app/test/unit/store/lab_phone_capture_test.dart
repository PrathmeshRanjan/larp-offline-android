import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:larp_offline_android/services/on_device/saved_local_speech.dart';
import 'package:larp_offline_android/services/store/lab_phone_capture.dart';
import 'package:larp_offline_android/services/store/larp_store.dart';

void main() {
  const captured = 1796373600000;
  final wav = File('tool/larp_stt/qualification/en_five_minutes.wav');
  const id = 'phone-mic-first-recording';
  late LarpStore store;
  late Map<Object?, Object?> receipt;

  setUp(() async {
    store = LarpStore.inMemory();
    receipt = {
      'id': id,
      'path': wav.path,
      'digest': (await SavedSpeechWave.open(wav)).digest,
      'startedAt': captured,
      'zone': 'Asia/Kolkata',
      'interrupted': false,
    };
  });
  tearDown(() => store.close());

  test('registers the original device clock and keeps it across retries', () async {
    await LabPhoneClip(receipt).finalizeIn(store);
    await LabPhoneClip({...receipt, 'startedAt': captured + 1000}).finalizeIn(store);
    final row = await store.select(store.recording).getSingle();
    expect(row.id, id);
    expect(row.source, 'phone_mic');
    expect(row.clockTrust, 'device');
    expect(row.startedAtUtc, captured);
    expect(row.captureZone, 'Asia/Kolkata');
    expect(row.audioSha256, receipt['digest']);
  });

  test('keeps interrupted and mismatched audio out of the reminder pipeline', () async {
    await expectLater(LabPhoneClip({...receipt, 'interrupted': true}).finalizeIn(store), throwsStateError);
    await expectLater(LabPhoneClip({...receipt, 'digest': 'wrong'}).finalizeIn(store), throwsFormatException);
    expect(await store.select(store.recording).get(), isEmpty);
  });
}
