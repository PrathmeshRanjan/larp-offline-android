import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:larp_offline_android/services/store/larp_store.dart';
import 'package:larp_offline_android/services/store/reminder_decisions.dart';
import 'package:larp_offline_android/services/store/reminder_lab_fixture.dart';
import 'package:larp_offline_android/services/store/reminder_lab_replay.dart';

void main() {
  const capture = 1796373600000;
  const now = capture + 1000;
  final taraBuild = 'a' * 64;
  final mayaBuild = 'b' * 64;
  late LarpStore store;
  late Directory inbox;
  late File wave;
  late String audioSha;

  Future<ReminderLabReplay> receipt({String model = 'tara', String pending = '', int start = capture}) async {
    await File('${inbox.path}/receipt.json').writeAsString(jsonEncode({
      'version': 1,
      'audio_sha256': audioSha,
      'duration_ms': (await wave.length() - 44) * 1000 ~/ 32000,
      'started_at_utc_ms': start,
      'capture_zone': 'Asia/Calcutta',
      'model': model,
      'model_build': model == 'tara' ? taraBuild : mayaBuild,
      'pending_reason': pending,
      'text': pending.isEmpty ? ReminderLabFixture.quote : '',
      'runner_ms': 100,
      'model_load_ms': 40,
      'inference_ms': 60,
      'reused': false,
    }));
    return ReminderLabReplay.read(inbox);
  }

  setUp(() async {
    inbox = await Directory.systemTemp.createTemp('larp-replay-');
    final fixture = File('tool/larp_stt/qualification/en_five_minutes.wav');
    audioSha = sha256.convert(await fixture.readAsBytes()).toString();
    wave = await fixture.copy('${inbox.path}/$audioSha.wav');
    store = LarpStore.inMemory();
  });

  tearDown(() async {
    await store.close();
    await inbox.delete(recursive: true);
  });

  test('missing model retains audio and retry derives the due time from the original capture', () async {
    final pending = await receipt(pending: 'missing');
    expect((await pending.apply(store, now: now)).state, 'pending');
    expect((await store.select(store.recording).getSingle()).startedAtUtc, capture);
    expect(await store.select(store.utterance).get(), isEmpty);
    expect(await store.select(store.proposal).get(), isEmpty);
    expect(await wave.exists(), isTrue);

    final finalReceipt = await receipt();
    await finalReceipt.apply(store, now: now + 50000);
    await finalReceipt.apply(store, now: now + 51000);
    final proposal = await store.select(store.proposal).getSingle();
    expect(jsonDecode(proposal.payload), containsPair('suggested_at_utc_ms', capture + 300000));
    expect(jsonDecode(proposal.payload), containsPair('quote', ReminderLabFixture.quote));
    expect(jsonDecode(proposal.payload), containsPair('stt_build', taraBuild));
    expect(await store.select(store.effect).get(), isEmpty);
  });

  test('model comparison and replay respect an existing decline', () async {
    final first = await receipt();
    await first.apply(store, now: now);
    final proposal = await store.select(store.proposal).getSingle();
    await ReminderDecisions(store, allowTestClock: true).decide(
      proposalId: proposal.id,
      reviewedRevision: 1,
      nowMs: now,
    );
    final second = await receipt(model: 'maya');
    expect((await second.apply(store, now: now)).state, 'comparison');
    await first.apply(store, now: now);
    expect((await store.select(store.utterance).getSingle()).asrModel, taraBuild);
    expect((await store.select(store.proposal).getSingle()).status, 'rejected');
    expect(await store.select(store.effect).get(), isEmpty);
  });

  test('rejects a changed capture clock and corrupted audio', () async {
    final pending = await receipt(pending: 'missing');
    await pending.apply(store, now: now);
    final changed = await receipt(start: capture + 1);
    await expectLater(changed.apply(store, now: now), throwsFormatException);
    final bytes = await wave.readAsBytes();
    bytes[bytes.length - 1] ^= 1;
    await wave.writeAsBytes(bytes);
    await expectLater(ReminderLabReplay.read(inbox), throwsFormatException);
    expect(await store.select(store.utterance).get(), isEmpty);
  });
}
