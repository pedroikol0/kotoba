import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';
import 'speech_native.dart' if (dart.library.js_interop) 'speech_web.dart';

/// Japanese text-to-speech using the voices already on the device or browser.
/// No network, no cost.
class Speech {
  Speech._();
  static final Speech instance = Speech._();

  static const sample = 'こんにちは。言葉を学びましょう。';

  String? get voice => Hive.box('srs_meta').get('voice') as String?;

  Future<void> setVoice(String? name) async {
    await Hive.box('srs_meta').put('voice', name);
  }

  /// Japanese voices available here (empty when the platform has no picker).
  Future<List<String>> voices() => voicesImpl();

  Future<void> speak(String text, {String? voice}) async {
    if (text.trim().isEmpty) return;
    try {
      await speakImpl(text, voice: voice ?? this.voice);
    } catch (e) {
      debugPrint('TTS failed: $e');
    }
  }
}
