import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'voice_choice.dart';

/// Phone/desktop implementation (flutter_tts).
class NativeSpeech {
  static const _googleEngine = 'com.google.android.tts';

  final FlutterTts _tts = FlutterTts();
  Future<void>? _ready;
  List<Map<dynamic, dynamic>> _japanese = const [];
  Map<dynamic, dynamic>? _voice;

  /// Set once a server voice fails, so the rest of the run stays offline.
  var _online = true;
  var _last = '';
  var _missing = false;

  Future<void> _init() async {
    try {
      await _useGoogleEngine();
      await _tts.setLanguage('ja-JP');
      await _pickVoice();
      // Some engines list no voices and still speak: ask about the language.
      if (_japanese.isEmpty) {
        _missing = await _tts.isLanguageAvailable('ja-JP') == false;
      }
      await _tts.setSpeechRate(0.5); // slightly slower than normal
      await _tts.setVolume(1.0);
      await _tts.setPitch(1.0);
      _tts.setErrorHandler((_) => _fallBack());
    } catch (e) {
      debugPrint('TTS init failed: $e');
    }
  }

  /// Android can have several speech engines; Google's may not be the default.
  Future<void> _useGoogleEngine() async {
    if (defaultTargetPlatform != TargetPlatform.android) return;
    try {
      final engines = (await _tts.getEngines as List?) ?? [];
      if (engines.contains(_googleEngine)) {
        await _tts.setEngine(_googleEngine);
      }
    } catch (e) {
      debugPrint('TTS engine selection failed: $e');
    }
  }

  Future<void> _pickVoice() async {
    try {
      // Voices can load asynchronously: wait briefly for them.
      List<dynamic> voices = [];
      for (var i = 0; i < 10; i++) {
        voices = (await _tts.getVoices as List?) ?? [];
        if (voices.isNotEmpty) break;
        await Future<void>.delayed(const Duration(milliseconds: 200));
      }
      _japanese = voices
          .whereType<Map>()
          .where(
            (v) => '${v['locale']}'
                .toLowerCase()
                .replaceAll('_', '-')
                .startsWith('ja'),
          )
          .toList();
      await _apply();
    } catch (e) {
      debugPrint('TTS voice selection failed: $e');
    }
  }

  Future<void> _apply() async {
    final pick = preferredVoice(_japanese, online: _online);
    _voice = pick;
    if (pick == null) return;
    await _tts.setVoice({
      'name': '${pick['name']}',
      'locale': '${pick['locale']}',
    });
  }

  /// A server voice stays silent without a connection: switch to a voice on
  /// the device and say it again.
  Future<void> _fallBack() async {
    final voice = _voice;
    if (!_online || voice == null || !needsNetwork(voice)) return;
    _online = false;
    try {
      await _apply();
      await _tts.speak(_last);
    } catch (e) {
      debugPrint('TTS fallback failed: $e');
    }
  }

  /// Speaks [text] in Japanese, replacing anything already being spoken.
  Future<bool> speak(String text) async {
    try {
      await (_ready ??= _init());
      if (_missing) {
        _ready = null; // a voice may be installed before the next try
        _missing = false;
        return false;
      }
      _last = text;
      await _tts.speak(text);
    } catch (e) {
      debugPrint('TTS failed: $e');
    }
    return true;
  }
}

final _impl = NativeSpeech();

Future<bool> speakImpl(String text, {String? voice}) => _impl.speak(text);

/// Voice choice is only offered in the browser for now.
Future<List<String>> voicesImpl() async => [];
