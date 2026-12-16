import 'dart:js_interop';

@JS('speechSynthesis')
external _Synth get _synth;

extension type _Synth._(JSObject _) implements JSObject {
  external void cancel();
  external void resume();
  external bool get speaking;
  external bool get pending;
  external void speak(_Utterance u);
  external JSArray<_Voice> getVoices();
}

extension type _Voice._(JSObject _) implements JSObject {
  external String get name;
  external String get lang;
}

@JS('SpeechSynthesisUtterance')
extension type _Utterance._(JSObject _) implements JSObject {
  external _Utterance(String text);
  external set lang(String v);
  external set rate(num v);
  external set voice(_Voice v);
}

@JS('navigator.onLine')
external bool get _online;

String? _googleJapanese(List<_Voice> all) {
  for (final v in all) {
    if (v.lang.toLowerCase().startsWith('ja') && v.name.startsWith('Google')) {
      return v.name;
    }
  }
  return null;
}

/// Names of the Japanese voices the browser offers.
Future<List<String>> voicesImpl() async {
  // Browsers load voices lazily: retry for a moment.
  for (var i = 0; i < 10; i++) {
    final all = _synth.getVoices().toDart;
    final ja = [
      for (final v in all)
        if (v.lang.toLowerCase().replaceAll('_', '-').startsWith('ja')) v.name,
    ];
    if (ja.isNotEmpty) {
      // Google's network voices sound best: list them first.
      ja.sort((a, b) {
        final ga = a.startsWith('Google') ? 0 : 1;
        final gb = b.startsWith('Google') ? 0 : 1;
        return ga != gb ? ga - gb : a.compareTo(b);
      });
      return ja;
    }
    await Future<void>.delayed(const Duration(milliseconds: 200));
  }
  return [];
}

/// The utterance being said. Safari drops one nothing refers to any more,
/// and then stays silent.
final _alive = <_Utterance>[];

/// Browser implementation: the Web Speech API called directly (the extra
/// volume/pitch options of flutter_tts made Chrome play silently).
Future<bool> speakImpl(String text, {String? voice}) async {
  final u = _Utterance(text)
    ..lang = 'ja-JP'
    ..rate = 0.85;
  final all = _synth.getVoices().toDart;
  final wanted = voice ?? (_online ? _googleJapanese(all) : null);
  for (final v in all) {
    if (v.name == wanted) {
      u.voice = v;
      break;
    }
  }
  // Safari loses an utterance asked for right after a cancel, and can be left
  // paused by an earlier one: cancel only what is really going on, and wake
  // the speaker before asking.
  if (_synth.speaking || _synth.pending) _synth.cancel();
  _synth.resume();
  _alive.add(u);
  if (_alive.length > 3) _alive.removeAt(0);
  _synth.speak(u);
  // An empty list means the voices are not loaded yet, not that none exist.
  return all.isEmpty || all.any((v) => v.lang.toLowerCase().startsWith('ja'));
}
