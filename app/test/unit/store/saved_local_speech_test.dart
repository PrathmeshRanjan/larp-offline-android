import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:drift/drift.dart' show Value;
import 'package:flutter_test/flutter_test.dart';
import 'package:larp_offline_android/services/on_device/saved_local_speech.dart';
import 'package:larp_offline_android/services/store/larp_store.dart';
import 'package:larp_offline_android/services/store/reminder_decisions.dart';

class _Engine implements SavedSpeechEngine {
  int calls = 0;
  String text = '';
  String pending = '';
  Completer<void>? started;
  Completer<void>? release;

  @override
  Future<String> build(SavedSpeechModel model) async => (model == SavedSpeechModel.tara ? 'a' : 'b') * 64;

  @override
  Future<SpeechDecode> decode(SavedSpeechModel model, Uint8List wave) async {
    calls++;
    started?.complete();
    await release?.future;
    return (text: text, pendingReason: pending, runnerMs: 52, loadMs: 22, inferenceMs: 24);
  }
}

void main() {
  const captured = 1796373600000;
  const reference = 'Remind me to call the office in five minutes.';
  final qualification = Directory('tool/larp_stt/qualification');
  final cases =
      (jsonDecode(File('${qualification.path}/cases.json').readAsStringSync()) as List).cast<Map<String, dynamic>>();
  late LarpStore store;
  late _Engine engine;
  late SavedLocalSpeech processor;

  Future<void> recording(File file, {String source = 'phone_mic', String clock = 'device', String? digest}) async {
    final wave = await SavedSpeechWave.open(file);
    await store.into(store.recording).insert(RecordingCompanion.insert(
          id: 'recording',
          source: source,
          startedAtUtc: captured,
          clockTrust: Value(clock),
          codec: 'pcm16',
          sampleRate: 16000,
          durationMs: Value(wave.durationMs),
          status: 'finalized',
          audioSha256: Value(digest ?? wave.digest),
          captureZone: const Value('Asia/Kolkata'),
        ));
  }

  File fixture(String name) => File('${qualification.path}/$name.wav');

  Future<SavedSpeechResult> run(File file, {SavedSpeechModel model = SavedSpeechModel.tara, bool fixture = false}) =>
      processor.run('recording', file, model: model, nowMs: () => captured + 52000, allowTestClock: fixture);

  setUp(() {
    store = LarpStore.inMemory();
    engine = _Engine();
    processor = SavedLocalSpeech(store, engine);
  });
  tearDown(() => store.close());

  test('keeps pending audio, retries from its original clock and skips duplicate inference', () async {
    final file = fixture('en_five_minutes');
    await recording(file);
    engine.pending = 'missing';
    expect((await run(file)).state, 'pending');
    expect((await store.select(store.recording).getSingle()).status, 'finalized');
    expect(await store.select(store.utterance).get(), isEmpty);
    engine.pending = '';
    engine.text = reference;
    expect((await run(file)).state, 'review');
    await run(file);
    expect(engine.calls, 2);
    final proposal = await store.select(store.proposal).getSingle();
    final decoded = jsonDecode(proposal.payload);
    expect(decoded['quote'], reference);
    expect(decoded['suggested_at_utc_ms'], captured + 300000);
    expect(decoded['stt_build'], await engine.build(SavedSpeechModel.tara));
    expect(await store.select(store.effect).get(), isEmpty);
  });

  test('alternate model and replay keep the first transcript and decline', () async {
    final file = fixture('en_five_minutes');
    await recording(file);
    engine.text = reference;
    await run(file);
    final proposal = await store.select(store.proposal).getSingle();
    await ReminderDecisions(store).decide(
      proposalId: proposal.id,
      reviewedRevision: 1,
      nowMs: captured + 53000,
    );
    engine.text = 'reimind me to call the office in 5 minutes';
    final alternate = await run(file, model: SavedSpeechModel.maya);
    expect(alternate.state, 'comparison');
    expect(alternate.decode?.text, engine.text);
    await run(file);
    expect((await store.select(store.utterance).getSingle()).body, reference);
    expect((await store.select(store.proposal).getSingle()).status, 'rejected');
    expect(await store.select(store.effect).get(), isEmpty);
  });

  test('a recording deleted during decode stays deleted', () async {
    final file = fixture('en_five_minutes');
    await recording(file);
    engine.text = reference;
    engine.started = Completer<void>();
    engine.release = Completer<void>();
    final result = run(file);
    await engine.started!.future;
    await store.delete(store.recording).go();
    engine.release!.complete();
    expect((await result).state, 'unavailable');
    expect(await store.select(store.recording).get(), isEmpty);
    expect(await store.select(store.utterance).get(), isEmpty);
    expect(await store.select(store.proposal).get(), isEmpty);
  });

  test('recognizes a transcript persisted by the existing store path', () async {
    final file = fixture('en_five_minutes');
    await recording(file);
    await store.update(store.recording).write(const RecordingCompanion(status: Value('transcribed')));
    await store.into(store.utterance).insert(UtteranceCompanion.insert(
          id: 'existing-utterance',
          recordingId: 'recording',
          t0Ms: 0,
          t1Ms: 500,
          body: reference,
          bodyNorm: reference.toLowerCase(),
          asrModel: Value(await engine.build(SavedSpeechModel.tara)),
          createdAt: captured + 500,
        ));
    final prior = await run(file);
    expect(prior.state, 'noProposal'); // The existing source still needs an episode link.
    expect(engine.calls, 0);
    expect((await store.select(store.utterance).getSingle()).id, 'existing-utterance');
  });

  test('blocks mismatched audio and requires explicit fixture permission', () async {
    final file = fixture('en_five_minutes');
    await recording(file, source: 'fixture', clock: 'injected_test');
    expect((await run(file)).state, 'unavailable');
    await expectLater(run(fixture('en_relative'), fixture: true), throwsFormatException);
    expect(engine.calls, 0);
  });

  for (final entry in cases) {
    final id = entry['id'] as String;
    test('qualification fixture $id preserves source or abstains as expected', () async {
      final file = fixture(id);
      final wave = await SavedSpeechWave.open(file);
      expect(wave.digest, entry['sha256']);
      await recording(file);
      final text = entry['transcript'] as String;
      engine.text = text;
      final result = await run(file);
      final delay = entry['expected_delay_minutes'] as int?;
      if (delay == null) {
        expect(result.state, text.isEmpty ? 'quiet' : 'noProposal');
        expect(await store.select(store.proposal).get(), isEmpty);
      } else {
        expect(result.state, 'review');
        final row = await store.select(store.proposal).getSingle();
        final payload = jsonDecode(row.payload);
        expect(payload['quote'], text);
        expect(payload['suggested_at_utc_ms'], captured + delay * 60000);
      }
      expect(await store.select(store.effect).get(), isEmpty);
    });
  }
}
