import 'package:flutter/services.dart';

import 'saved_local_speech.dart';

/// Android bridge to the bundled, pinned Sherpa runtime. The host owns temporary-file cleanup.
class AndroidSavedSpeech implements SavedSpeechEngine {
  const AndroidSavedSpeech();

  static const channel = MethodChannel('ai.larp/saved_speech');

  @override
  Future<String> build(SavedSpeechModel model) async {
    final build = await channel.invokeMethod<String>('modelBuild', model.name);
    if (build == null) throw StateError('No local speech build');
    return build;
  }

  @override
  Future<SpeechDecode> decode(SavedSpeechModel model, Uint8List wave) async {
    final result = await channel.invokeMapMethod<String, Object?>('decode', {'model': model.name, 'wave': wave});
    if (result == null) throw StateError('No local speech result');
    return (
      text: result['text'] as String,
      pendingReason: result['reason'] as String,
      runnerMs: result['runnerMs'] as int,
      loadMs: result['loadMs'] as int,
      inferenceMs: result['inferenceMs'] as int,
    );
  }
}
