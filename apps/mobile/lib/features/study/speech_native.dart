import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

/// Phone/desktop implementation (flutter_tts).
class NativeSpeech {
  final FlutterTts _tts = FlutterTts();
  Future<void>? _ready;

  Future<void> _init() async {
    try {
      await _tts.setLanguage('ja-JP');
      await _pickVoice();
      await _tts.setSpeechRate(0.5); // slightly slower than normal
      await _tts.setVolume(1.0);
      await _tts.setPitch(1.0);
    } catch (e) {
      debugPrint('TTS init failed: $e');
    }
  }

  /// Chrome's default ja-JP voice can be a network ("Google ...") voice that
  /// stays silent offline. Prefer a voice installed on the device.
  Future<void> _pickVoice() async {
    try {
      // Browsers load voices asynchronously: wait briefly for them.
      List<dynamic> voices = [];
      for (var i = 0; i < 10; i++) {
        voices = (await _tts.getVoices as List?) ?? [];
        if (voices.isNotEmpty) break;
        await Future<void>.delayed(const Duration(milliseconds: 200));
      }
      final ja = voices
          .whereType<Map>()
          .where(
            (v) => '${v['locale']}'
                .toLowerCase()
                .replaceAll('_', '-')
                .startsWith('ja'),
          )
          .toList();
      if (ja.isEmpty) return;
      Map pick = ja.firstWhere(
        (v) =>
            '${v['name']}'.contains('Kyoko') ||
            '${v['name']}'.contains('Otoya'),
        orElse: () => ja.firstWhere(
          (v) => !'${v['name']}'.startsWith('Google'),
          orElse: () => ja.first,
        ),
      );
      await _tts.setVoice({
        'name': '${pick['name']}',
        'locale': '${pick['locale']}',
      });
    } catch (e) {
      debugPrint('TTS voice selection failed: $e');
    }
  }

  /// Speaks [text] in Japanese, replacing anything already being spoken.
  Future<void> speak(String text) async {
    if (text.trim().isEmpty) return;
    try {
      await (_ready ??= _init());
      await _tts.speak(text);
    } catch (e) {
      debugPrint('TTS failed: $e');
    }
  }
}

final _impl = NativeSpeech();

Future<void> speakImpl(String text, {String? voice}) => _impl.speak(text);

/// Voice choice is only offered in the browser for now.
Future<List<String>> voicesImpl() async => [];
