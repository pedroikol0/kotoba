import 'package:hive/hive.dart';
import 'package:kotoba_srs/kotoba_srs.dart';

/// Aggregate numbers for the home screen.
class SrsStats {
  const SrsStats({
    required this.seen,
    required this.known,
    required this.reviews,
    required this.dueToday,
  });

  /// Cards reviewed at least once.
  final int seen;

  /// Cards whose memory is stable (stability of 21 days or more).
  final int known;

  /// Total number of reviews ever done.
  final int reviews;

  /// Cards due before the end of today.
  final int dueToday;
}

/// Stores each kanji's [SrsCard] on the device (one Hive entry per kanji).
class SrsRepository {
  SrsRepository({Box? cards, Box? meta})
    : _cards = cards ?? Hive.box('srs_cards'),
      _meta = meta ?? Hive.box('srs_meta');

  final Box _cards;
  final Box _meta;

  /// For widgets that rebuild when any card changes.
  Box get cardsBox => _cards;

  static DateTime endOfDay(DateTime now) =>
      DateTime(now.year, now.month, now.day + 1);

  static const _knownStability = 21.0;

  SrsCard get(String kanji) {
    final v = _cards.get(kanji);
    return v is Map ? SrsCard.fromJson(v) : const SrsCard.fresh();
  }

  Future<void> put(String kanji, SrsCard card) =>
      _cards.put(kanji, card.toJson());

  /// Forget a card entirely (used when undoing its very first review).
  Future<void> remove(String kanji) => _cards.delete(kanji);

  /// How many brand-new kanji were started today.
  int newToday(DateTime now) => _meta.get('new_day') == _dayKey(now)
      ? (_meta.get('new_count') as int? ?? 0)
      : 0;

  Future<void> setNewToday(DateTime now, int count) async {
    await _meta.put('new_day', _dayKey(now));
    await _meta.put('new_count', count < 0 ? 0 : count);
  }

  /// Number of the given kanji that have been reviewed at least once.
  int seenAmong(Iterable<String> kanji) =>
      kanji.where((k) => _cards.containsKey(k)).length;

  SrsStats stats(DateTime now) {
    final end = endOfDay(now).millisecondsSinceEpoch;
    var seen = 0, known = 0, reviews = 0, due = 0;
    for (final key in _cards.keys) {
      final v = _cards.get(key);
      if (v is! Map) continue;
      final card = SrsCard.fromJson(v);
      if (card.isNew) continue;
      seen++;
      reviews += card.reps;
      if (card.phase == CardPhase.review && card.stability >= _knownStability) {
        known++;
      }
      final d = card.due;
      if (d != null && d.millisecondsSinceEpoch < end) due++;
    }
    return SrsStats(seen: seen, known: known, reviews: reviews, dueToday: due);
  }

  /// The earliest due time after [now], or null if nothing is scheduled.
  DateTime? nextDue(DateTime now) {
    DateTime? best;
    for (final key in _cards.keys) {
      final v = _cards.get(key);
      if (v is! Map) continue;
      final d = SrsCard.fromJson(v).due;
      if (d != null && d.isAfter(now) && (best == null || d.isBefore(best))) {
        best = d;
      }
    }
    return best;
  }

  static String _dayKey(DateTime d) => '${d.year}-${d.month}-${d.day}';
}
