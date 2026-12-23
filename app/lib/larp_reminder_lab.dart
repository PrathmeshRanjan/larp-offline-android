import 'dart:io';

import 'package:drift/drift.dart' hide Column;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:larp_offline_android/l10n/app_localizations.dart';
import 'package:larp_offline_android/pages/proposals/reminder_review_card.dart';
import 'package:larp_offline_android/services/on_device/android_saved_speech.dart';
import 'package:larp_offline_android/services/on_device/saved_local_speech.dart';
import 'package:larp_offline_android/services/store/device_reminder_adapter.dart';
import 'package:larp_offline_android/services/store/lab_phone_capture.dart';
import 'package:larp_offline_android/services/store/larp_store.dart';
import 'package:larp_offline_android/services/store/reminder_lab_fixture.dart';
import 'package:larp_offline_android/services/store/reminder_lab_replay.dart';
import 'package:larp_offline_android/services/store/saved_speech_fixture.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const adapter = DeviceReminderAdapter();
  if (!kDebugMode || !Platform.isAndroid || !await adapter.isAvailable()) {
    runApp(
      const MaterialApp(
        home: Scaffold(body: Center(child: Text('Use the Android dev debug build.'))),
      ),
    );
    return;
  }
  final fixtures = await SavedSpeechFixtures.load();
  if (fixtures == null || fixtures.cases.isEmpty) {
    runApp(
      const MaterialApp(
        home: Scaffold(body: Center(child: Text('The bundled speech fixtures could not be loaded.'))),
      ),
    );
    return;
  }
  final folder = Directory('${fixtures.directory.path}/larp');
  await folder.create(recursive: true);
  final store = LarpStore.open(File('${folder.path}/larp.db'));
  runApp(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: ReminderLabPage(
        store,
        fixtures: fixtures,
      ),
    ),
  );
}

// This entrypoint runs without the inherited app. Live capture is available in the isolated shell.
class ReminderLabPage extends StatefulWidget {
  const ReminderLabPage(this.store, {super.key, this.replayInbox, this.fixtures});
  final LarpStore store;
  final Directory? replayInbox;
  final SavedSpeechFixtures? fixtures;

  @override
  State<ReminderLabPage> createState() => _ReminderLabState();
}

class _ReminderLabState extends State<ReminderLabPage> with WidgetsBindingObserver {
  static const _adapter = DeviceReminderAdapter();
  late Stream<ProposalData?> _proposal;
  String _effectId = ReminderLabFixture.effectId;
  Future<EffectData?>? _effect;
  bool _creating = false;
  bool _capturing = false;
  bool _stopping = false;
  static const _capture = LabPhoneCapture();
  List<LabPhoneClip> _phoneClips = [];
  LabPhoneClip? _clip;
  bool get _busy => _creating || _capturing;
  String? _issue;
  String? _caseId;
  SavedSpeechModel _speechModel = SavedSpeechModel.tara;
  LarpStore get _store => widget.store;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _caseId = widget.fixtures?.cases.first.id;
    _watchProposal(_effectId);
    _effect = _readEffect();
    if (widget.fixtures != null) _restorePhoneClips();
  }

  void _watchProposal(String effectId) {
    _effectId = effectId;
    _proposal = (_store.select(
      _store.proposal,
    )..where((p) => p.dedupeKey.equals(effectId) & p.status.equals('proposed')))
        .watchSingleOrNull();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  void _refresh() {
    final effect = _readEffect();
    setState(() {
      _effect = effect;
    });
  }

  Future<EffectData?> _readEffect() async {
    final effectId = _effectId;
    // Open or migrate the store before the native connection touches it.
    await _store.customSelect('SELECT 1').get();
    await _adapter.reconcile();
    return (_store.select(_store.effect)..where((row) => row.id.equals(effectId))).getSingleOrNull();
  }

  Future<void> _prepareFixture() async {
    setState(() {
      _creating = true;
      _issue = null;
    });
    try {
      final zone = await _adapter.captureZone();
      if (zone == null) return;
      final now = DateTime.now().millisecondsSinceEpoch;
      await ReminderLabFixture.prepare(_store, now: now, zone: zone);
      if (mounted) {
        _watchProposal(ReminderLabFixture.effectId);
        _refresh();
      }
    } catch (_) {
      if (mounted) setState(() => _issue = 'Could not prepare the synthetic fixture.');
    } finally {
      if (mounted) setState(() => _creating = false);
    }
  }

  Future<void> _importReplay(Directory inbox) async {
    setState(() {
      _creating = true;
      _issue = null;
    });
    try {
      final receipt = await ReminderLabReplay.read(inbox);
      final outcome = await receipt.apply(_store, now: DateTime.now().millisecondsSinceEpoch);
      if (!mounted) return;
      _watchProposal(receipt.effectId);
      _issue = switch (outcome.state) {
        'pending' => 'Pending ${receipt.model}: ${receipt.pendingReason}. Saved WAV retained for retry.',
        'comparison' => 'Comparison only. This recording already has a final transcript.',
        'quiet' => 'No speech in the saved WAV.',
        _ => '${receipt.model} ${receipt.reused ? "cached" : "fresh"} · '
            'runner ${receipt.runnerMs} ms · load ${receipt.loadMs} ms · decode ${receipt.decodeMs} ms · '
            'proposal ${outcome.proposalMs} ms',
      };
      _refresh();
    } catch (_) {
      if (mounted) setState(() => _issue = 'Could not load the saved-audio replay.');
    } finally {
      if (mounted) setState(() => _creating = false);
    }
  }

  Future<void> _restorePhoneClips() async {
    try {
      final clips = await _capture.list();
      if (!mounted || _capturing || _creating || clips.isEmpty) return;
      setState(() {
        _phoneClips = clips;
        _selectPhoneClip(clips.first);
      });
    } catch (_) {
      if (mounted) setState(() => _issue = 'Could not recover saved phone recordings.');
    }
  }

  void _selectPhoneClip(LabPhoneClip clip) {
    _clip = clip;
    _watchProposal(SavedLocalSpeech.effectId(clip.digest));
    _effect = _readEffect();
    _issue = clip.interrupted ? 'Recording interrupted. Audio retained in the lab.' : null;
  }

  Future<void> _recordPhoneClip() async {
    setState(() {
      _capturing = true;
      _stopping = false;
      _issue = null;
    });
    LabPhoneClip? clip;
    try {
      final saved = await _capture.start();
      clip = saved;
      if (!mounted) return;
      setState(() {
        _phoneClips = [saved, ..._phoneClips];
        _selectPhoneClip(saved);
      });
    } on PlatformException catch (error) {
      if (mounted) {
        setState(() {
          _issue = switch (error.code) {
            'permission_granted' => 'Microphone allowed. Tap Record to start.',
            'permission_denied' => 'Enable microphone permission in Android app settings to record.',
            'no_samples' => 'No microphone audio was captured.',
            _ => 'Could not save the phone recording.',
          };
        });
      }
    } catch (_) {
      if (mounted) setState(() => _issue = 'Could not save the phone recording.');
    } finally {
      if (mounted) setState(() => _capturing = false);
    }
    if (!mounted || clip == null || clip.interrupted) return;
    await _transcribePhoneClip(clip);
  }

  Future<void> _stopPhoneClip() async {
    setState(() => _stopping = true);
    try {
      await _capture.stop();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _stopping = false;
        _issue = 'Could not request stop. The recording ends automatically after 20 seconds.';
      });
    }
  }

  Future<void> _transcribePhoneClip(LabPhoneClip clip) => _runSpeech(() async {
        await clip.finalizeIn(_store);
        return (recordingId: clip.id, file: clip.file, digest: clip.digest);
      });

  Future<void> _runSavedSpeech(SavedSpeechFixtures fixtures, String caseId) => _runSpeech(() async {
        final zone = await _adapter.captureZone();
        if (zone == null) throw StateError('Missing device time zone');
        return fixtures.prepare(_store, caseId, captureTime: DateTime.now().millisecondsSinceEpoch, zone: zone);
      }, allowTestClock: true);

  Future<void> _runSpeech(
    Future<({String recordingId, File file, String digest})> Function() prepare, {
    bool allowTestClock = false,
  }) async {
    final model = _speechModel;
    setState(() {
      _creating = true;
      _issue = null;
    });
    try {
      int now() => DateTime.now().millisecondsSinceEpoch;
      final clip = await prepare();
      final outcome = await SavedLocalSpeech(
        _store,
        const AndroidSavedSpeech(),
      ).run(clip.recordingId, clip.file, model: model, nowMs: now, allowTestClock: allowTestClock);
      if (!mounted) return;
      _watchProposal(SavedLocalSpeech.effectId(clip.digest));
      final decode = outcome.decode;
      _issue = switch (outcome.state) {
        'pending' => 'Pending ${model.name}: ${decode?.pendingReason}. Saved WAV retained for retry.',
        'quiet' => 'No speech in the saved WAV.',
        'comparison' => 'Comparison only. The original transcript and decision are kept.',
        'noProposal' => 'No new reminder proposal.',
        'review' => 'Reminder ready for review.',
        _ => 'The recording is unavailable.',
      };
      if (decode != null && decode.pendingReason.isEmpty && decode.text.isNotEmpty) {
        _issue = '$_issue\n${model.name} · runner ${decode.runnerMs} ms · load ${decode.loadMs} ms · '
            'inference ${decode.inferenceMs} ms'
            '${outcome.proposalMs == null ? "" : " · rules ${outcome.proposalMs} ms"}\n${decode.text}';
      }
      _refresh();
    } catch (_) {
      if (mounted) setState(() => _issue = 'Could not process the saved recording.');
    } finally {
      if (mounted) setState(() => _creating = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Larp Reminder Lab')),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (widget.fixtures case final fixtures?) ...[
              FilledButton(
                key: const Key('phone_capture'),
                onPressed:
                    _creating || (_capturing && _stopping) ? null : (_capturing ? _stopPhoneClip : _recordPhoneClip),
                child: Text(_capturing ? (_stopping ? 'Saving…' : 'Stop recording') : 'Record with phone mic'),
              ),
              if (_phoneClips.isNotEmpty) ...[
                DropdownButton<LabPhoneClip>(
                  key: const Key('phone_capture_history'),
                  value: _clip,
                  isExpanded: true,
                  items: [
                    for (final clip in _phoneClips)
                      DropdownMenuItem(
                        value: clip,
                        child: Text(
                          '${DateTime.fromMillisecondsSinceEpoch(clip.startedAt).toLocal()}'
                          '${clip.interrupted ? " · interrupted" : ""}',
                        ),
                      ),
                  ],
                  onChanged: _busy
                      ? null
                      : (clip) {
                          if (clip != null) setState(() => _selectPhoneClip(clip));
                        },
                ),
                OutlinedButton(
                  key: const Key('retry_phone_capture'),
                  onPressed: _busy || _clip == null || _clip!.interrupted ? null : () => _transcribePhoneClip(_clip!),
                  child: const Text('Transcribe phone recording'),
                ),
              ],
              DropdownButton<String>(
                key: const Key('saved_speech_fixture'),
                value: _caseId,
                isExpanded: true,
                items: [
                  for (final entry in fixtures.cases) DropdownMenuItem(value: entry.id, child: Text(entry.label))
                ],
                onChanged: _busy
                    ? null
                    : (value) {
                        if (value == null) return;
                        final fixture = fixtures.cases.singleWhere((entry) => entry.id == value);
                        setState(() {
                          _caseId = value;
                          _issue = null;
                          _watchProposal(SavedLocalSpeech.effectId(fixture.sha256));
                          _effect = _readEffect();
                        });
                      },
              ),
              DropdownButton<SavedSpeechModel>(
                key: const Key('saved_speech_model'),
                value: _speechModel,
                items: const [
                  DropdownMenuItem(value: SavedSpeechModel.tara, child: Text('Tara INT8')),
                  DropdownMenuItem(value: SavedSpeechModel.maya, child: Text('Maya INT8')),
                ],
                onChanged: _busy ? null : (value) => setState(() => _speechModel = value!),
              ),
              FilledButton(
                key: const Key('transcribe_saved_wav'),
                onPressed: _busy || _caseId == null ? null : () => _runSavedSpeech(fixtures, _caseId!),
                child: Text(_creating ? 'Transcribing…' : 'Transcribe saved WAV'),
              ),
            ] else
              const Text('Synthetic approval and reboot test. The fixture uses a test clock and a five-minute delay.'),
            Wrap(
              spacing: 8,
              children: [
                if (widget.fixtures == null)
                  FilledButton(onPressed: _creating ? null : _prepareFixture, child: const Text('Prepare fixture')),
                if (widget.replayInbox case final inbox?)
                  OutlinedButton(
                    key: const Key('load_saved_audio_replay'),
                    onPressed: _creating ? null : () => _importReplay(inbox),
                    child: const Text('Load saved audio replay'),
                  ),
                OutlinedButton(onPressed: _refresh, child: const Text('Refresh delivery status')),
                TextButton(onPressed: _openPermissions, child: const Text('Reminder permissions')),
              ],
            ),
            if (_issue case final issue?) Text(issue),
            StreamBuilder<ProposalData?>(
              key: ValueKey(_effectId),
              stream: _proposal,
              builder: (context, snapshot) {
                final proposal = snapshot.data;
                if (_busy || proposal == null) return const SizedBox.shrink();
                return ReminderReviewCard(
                  key: ValueKey(proposal.id),
                  proposal: proposal,
                  store: _store,
                  adapter: _adapter,
                  allowTestClock: true,
                  now: () => DateTime.now().millisecondsSinceEpoch,
                );
              },
            ),
            FutureBuilder<EffectData?>(
              future: _effect,
              builder: (context, snapshot) => Text(
                snapshot.hasError ? 'Could not read delivery status.' : snapshot.data?.status ?? 'No scheduled effect.',
              ),
            ),
          ],
        ),
      );

  Future<void> _openPermissions() async {
    try {
      await _adapter.openPermissions();
    } catch (_) {
      if (mounted) setState(() => _issue = 'Could not open reminder settings.');
    }
  }
}
