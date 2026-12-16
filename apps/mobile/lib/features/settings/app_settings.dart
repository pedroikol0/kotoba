import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';

/// In what order a session shows its cards.
enum SessionOrder {
  /// Reviews first, then new kanji.
  dueFirst('Reviews first'),

  /// New kanji first, while you are fresh.
  newFirst('New first'),

  /// New kanji spread evenly between the reviews.
  mixed('Mixed');

  const SessionOrder(this.label);
  final String label;
}

/// The user's preferences, kept on the device. Every value has a default, so
/// a fresh install works without ever opening the settings.
class AppSettings extends ChangeNotifier {
  AppSettings(this._box);

  static AppSettings? _instance;

  /// The settings of the running app.
  static AppSettings get instance =>
      _instance ??= AppSettings(Hive.box('srs_meta'));

  /// Forgets the shared settings, so a test can open its own box.
  @visibleForTesting
  static void forget() => _instance = null;

  final Box _box;

  static const newPerDayOptions = [3, 5, 10, 15, 20, 30, 50];

  /// 0 means no limit.
  static const maxReviewOptions = [0, 20, 30, 50, 100, 200];
  static const retentionOptions = [0.80, 0.85, 0.90, 0.95];
  static const learningStepOptions = [1, 5, 10, 30];

  T _get<T>(String key, T fallback) {
    final v = _pending.containsKey('s.$key')
        ? _pending['s.$key']
        : _box.get('s.$key');
    return v is T ? v : fallback;
  }

  /// Values being written. On an iPhone the browser can leave a write to its
  /// database waiting for a long time, or refuse it (private tabs); the app
  /// goes on with the value in hand instead of waiting for the disk.
  final _pending = <String, Object>{};

  Future<void> _set(String key, Object value) async {
    _pending['s.$key'] = value;
    notifyListeners();
    try {
      await _box.put('s.$key', value).timeout(const Duration(seconds: 2));
      _pending.remove('s.$key');
    } catch (_) {
      // Kept for this session only.
    }
  }

  // ── study ─────────────────────────────────────────────────────────────

  /// New kanji to start per day.
  int get newPerDay => _get('newPerDay', 5);
  Future<void> setNewPerDay(int v) => _set('newPerDay', v);

  /// Most reviews per day; 0 for no limit. Reviews left out stay due, and
  /// new kanji wait while the day is full.
  int get maxReviews => _get('maxReviews', 20);
  Future<void> setMaxReviews(int v) => _set('maxReviews', v);

  SessionOrder get order {
    final name = _get<String>('order', SessionOrder.dueFirst.name);
    return SessionOrder.values.firstWhere(
      (o) => o.name == name,
      orElse: () => SessionOrder.dueFirst,
    );
  }

  Future<void> setOrder(SessionOrder v) => _set('order', v.name);

  /// The share of cards you want to remember when they come back. Higher
  /// means more reviews for longer memory.
  double get retention => _get('retention', 0.90);
  Future<void> setRetention(double v) => _set('retention', v);

  /// Minutes before a card you missed comes back.
  int get learningStep => _get('learningStep', 10);
  Future<void> setLearningStep(int v) => _set('learningStep', v);

  /// The first-access tutorial was finished or skipped.
  bool get tutorialSeen => _get('tutorialSeen', false);
  Future<void> setTutorialSeen() => _set('tutorialSeen', true);

  // ── someone new to Japanese ──────────────────────────────────────────

  /// The answer to "can you read kana?": "new", "reads", or "" unanswered.
  String get kanaLevel => _get('kanaLevel', '');
  Future<void> setKanaLevel(String v) => _set('kanaLevel', v);

  /// Latin letters under the readings. On by default for who cannot read
  /// kana yet.
  bool get romaji => _get('romaji', kanaLevel == 'new');
  Future<void> setRomaji(bool v) => _set('romaji', v);

  /// Went on to the kanji before finishing the hiragana.
  bool get kanaPathSkipped => _get('kanaPathSkipped', false);
  Future<void> setKanaPathSkipped() => _set('kanaPathSkipped', true);

  /// Guide notes whose (!) has been opened: it pulses only until then.
  bool hintSeen(String topic) =>
      _get('hintsSeen', '').split(',').contains(topic);
  Future<void> setHintSeen(String topic) {
    if (hintSeen(topic)) return Future.value();
    final seen = _get('hintsSeen', '');
    return _set('hintsSeen', seen.isEmpty ? topic : '$seen,$topic');
  }

  bool get kanaExamPassed => _get('kanaExamPassed', false);
  Future<void> setKanaExamPassed() => _set('kanaExamPassed', true);

  bool get guideSeen => _get('guideSeen', false);
  Future<void> setGuideSeen() => _set('guideSeen', true);

  // ── look ──────────────────────────────────────────────────────────────

  static const textScaleOptions = [0.9, 1.0, 1.15, 1.3];

  /// The largest text every screen is tested at.
  static const maxTextScale = 1.6;

  /// The size the person asked the device for, adjusted by the app's own
  /// setting.
  static double effectiveTextScale(double system, double setting) =>
      (system * setting).clamp(0.8, maxTextScale);

  /// "paper", "dark" or "system" (follow the device).
  String get themeName {
    final v = _get('theme', 'paper');
    return v == 'dark' || v == 'system' ? v : 'paper';
  }

  Future<void> setThemeName(String v) => _set('theme', v);

  /// "digital" (plain strokes, the default) or "mincho" (brush strokes).
  String get kanaFont {
    final v = _get('kanaFont', 'digital');
    return v == 'mincho' ? v : 'digital';
  }

  Future<void> setKanaFont(String v) => _set('kanaFont', v);

  /// "system" or a language code.
  String get language => _get('language', 'system');
  Future<void> setLanguage(String v) => _set('language', v);

  /// Multiplies the size of every text.
  double get textScale {
    final v = _get<double>('textScale', 1.0);
    return textScaleOptions.contains(v) ? v : 1.0;
  }

  Future<void> setTextScale(double v) => _set('textScale', v);

  // ── card ──────────────────────────────────────────────────────────────

  /// Read the reading aloud when the card is turned over.
  bool get autoPlay => _get('autoPlay', false);
  Future<void> setAutoPlay(bool v) => _set('autoPlay', v);

  /// Show "10m / 1d / 4d / 14d" under the answer buttons.
  bool get showIntervals => _get('showIntervals', true);
  Future<void> setShowIntervals(bool v) => _set('showIntervals', v);

  /// Show the "↑ skip ↓ undo" hint under the card.
  bool get showHints => _get('showHints', true);
  Future<void> setShowHints(bool v) => _set('showHints', v);

  bool get haptics => _get('haptics', true);
  Future<void> setHaptics(bool v) => _set('haptics', v);

  /// A full-screen animation at each milestone.
  bool get celebrations => _get('celebrations', true);
  Future<void> setCelebrations(bool v) => _set('celebrations', v);

  /// Turn the card over without the flip animation.
  bool get reduceMotion => _get('reduceMotion', false);
  Future<void> setReduceMotion(bool v) => _set('reduceMotion', v);

  /// Restores every preference to its default.
  Future<void> reset() async {
    final keys = _box.keys.where((k) => k.toString().startsWith('s.')).toList();
    await _box.deleteAll(keys);
    notifyListeners();
  }
}
