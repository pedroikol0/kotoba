import 'package:hive/hive.dart';
import 'package:kippu_kana/kippu_kana.dart';
import '../../core/safe_read.dart';

/// What you have learned of the kana. Kept with the rest of the progress, so
/// backup, restore and erase cover it.
class KanaProgress {
  KanaProgress([Box? box]) : _box = box ?? Hive.box('srs_meta');

  final Box _box;

  static const masteryKey = 'kana_mastery';

  /// Right answers in a row needed for a kana to count as known.
  static const mastered = 3;

  Map<String, int> get _streaks {
    final v = _box.get(masteryKey);
    return {
      if (v is Map)
        for (final e in v.entries) '${e.key}': readInt(e.value) ?? 0,
    };
  }

  int streak(String char) => _streaks[char] ?? 0;

  int knownAmong(Iterable<Gana> kana) {
    final s = _streaks;
    return kana.where((g) => (s[g.char] ?? 0) >= mastered).length;
  }

  /// Records an answer. In a lesson ([lesson]) the kana has just been shown
  /// and explained, so getting it right the first time of asking counts as
  /// learned at once: the row would otherwise stay at 0 after a whole lesson.
  /// A kana missed in the lesson has to earn it again.
  Future<void> record(
    String char, {
    required bool right,
    bool lesson = false,
    bool firstTry = true,
  }) {
    final s = _streaks;
    final next = !right
        ? 0
        : lesson && firstTry
        ? mastered
        : (s[char] ?? 0) + 1;
    s[char] = next > mastered ? mastered : next;
    return _box.put(masteryKey, s);
  }

  /// Best time for one kind of round; typing and tapping are not comparable.
  static String bestKey(
    Set<KanaScript> scripts, {
    required bool marked,
    required bool typed,
  }) {
    final s = [
      if (scripts.contains(KanaScript.hiragana)) 'h',
      if (scripts.contains(KanaScript.katakana)) 'k',
    ].join();
    return 'kana_best_$s${marked ? '_d' : ''}_${typed ? 'type' : 'tap'}';
  }

  Duration? best(String key) {
    final ms = readInt(_box.get(key));
    return ms == null ? null : Duration(milliseconds: ms);
  }

  /// Keeps [time] when it beats the record. Returns whether it did.
  Future<bool> submit(String key, Duration time) async {
    final old = best(key);
    if (old != null && old <= time) return false;
    await _box.put(key, time.inMilliseconds);
    return true;
  }
}

/// 42.0 or 1:07.3
String stopwatchLabel(Duration d) {
  final tenths = (d.inMilliseconds % 1000) ~/ 100;
  final seconds = d.inSeconds % 60;
  if (d.inMinutes == 0) return '$seconds.$tenths';
  return '${d.inMinutes}:${seconds.toString().padLeft(2, '0')}.$tenths';
}
