import 'package:hive/hive.dart';
import 'package:kippu_srs/kippu_srs.dart';
import '../../../core/safe_read.dart';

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
  SrsRepository({Box? cards, Box? meta, Box? log})
    : _cards = cards ?? Hive.box('srs_cards'),
      _meta = meta ?? Hive.box('srs_meta'),
      _log =
          log ?? (Hive.isBoxOpen(reviewLogBox) ? Hive.box(reviewLogBox) : null);

  final Box _cards;
  final Box _meta;

  /// Every answer ever given; null where the box was not opened (tests).
  final Box? _log;

  static const reviewLogBox = 'review_log';

  /// For widgets that rebuild when any card changes.
  Box get cardsBox => _cards;

  static DateTime endOfDay(DateTime now) =>
      DateTime(now.year, now.month, now.day + 1);

  static DateTime startOfDay(DateTime now) =>
      DateTime(now.year, now.month, now.day);

  static const _knownStability = 21.0;

  SrsCard get(String kanji) {
    final v = _cards.get(kanji);
    return v is Map ? SrsCard.fromJson(v) : const SrsCard.fresh();
  }

  Future<void> put(String kanji, SrsCard card) =>
      _cards.put(kanji, card.toJson());

  /// Adds one answer to the history and returns where it was written, so that
  /// [unlogReview] can take it back. Each entry is a plain list:
  /// `[when (ms), kanji, rating 1-4, phase before, minutes since the last
  /// review, minutes until it is due again]`. Keys are 0, 1, 2 … with no gaps.
  int? logReview({
    required DateTime at,
    required String kanji,
    required Rating rating,
    required SrsCard before,
    required SrsCard after,
  }) {
    final log = _log;
    if (log == null) return null;
    final key = log.length;
    log.put(key, [
      at.millisecondsSinceEpoch,
      kanji,
      rating.index + 1,
      before.phase.index,
      before.lastReview == null
          ? 0
          : at.difference(before.lastReview!).inMinutes,
      after.due == null ? 0 : after.due!.difference(at).inMinutes,
    ]);
    return key;
  }

  /// Takes back the answer written at [key], when it is the latest one.
  void unlogReview(int? key) {
    final log = _log;
    if (log == null || key == null || key != log.length - 1) return;
    log.delete(key);
  }

  /// How many answers are in the history.
  int get reviewCount => _log?.length ?? 0;

  /// Forget a card entirely (used when undoing its very first review).
  Future<void> remove(String kanji) => _cards.delete(kanji);

  /// How many brand-new kanji were started today.
  int newToday(DateTime now) => _meta.get('new_day') == _dayKey(now)
      ? (readInt(_meta.get('new_count')) ?? 0)
      : 0;

  Future<void> setNewToday(DateTime now, int count) =>
      // One write: the day and its count never get out of step.
      _meta.putAll({
        'new_day': _dayKey(now),
        'new_count': count < 0 ? 0 : count,
      });

  /// Whether answering [card] now is a review of something met on an earlier
  /// day. Coming back to it again the same day is not another one.
  static bool isReview(SrsCard card, DateTime now) =>
      !card.isNew && (card.lastReview?.isBefore(startOfDay(now)) ?? true);

  /// How many of those were answered today.
  int reviewsToday(DateTime now) => _meta.get('rev_day') == _dayKey(now)
      ? (readInt(_meta.get('rev_count')) ?? 0)
      : 0;

  Future<void> setReviewsToday(DateTime now, int count) => _meta.putAll({
    'rev_day': _dayKey(now),
    'rev_count': count < 0 ? 0 : count,
  });

  /// Reviews from earlier days still waiting today.
  int reviewsWaiting(DateTime now) {
    final end = endOfDay(now);
    final out = skipped;
    var n = 0;
    for (final key in _cards.keys) {
      if (out.contains(key)) continue;
      final v = _cards.get(key);
      if (v is! Map) continue;
      final card = SrsCard.fromJson(v);
      if (isReview(card, now) && (card.due?.isBefore(end) ?? false)) n++;
    }
    return n;
  }

  /// How many kanji you asked for today on top of the daily limit.
  int bonusToday(DateTime now) => _meta.get('bonus_day') == _dayKey(now)
      ? (readInt(_meta.get('bonus_count')) ?? 0)
      : 0;

  /// How many kanji one "learn more" adds.
  static const extraBatch = 5;

  /// Allows [extraBatch] more new kanji today, whatever the limit was.
  Future<void> learnMore(DateTime now, {required int newPerDay}) {
    // Count from what was really started, or a limit lowered during the day
    // would swallow the extra ones.
    final over = newToday(now) - newPerDay;
    final bonus = bonusToday(now);
    return _meta.putAll({
      'bonus_day': _dayKey(now),
      'bonus_count': (over > bonus ? over : bonus) + extraBatch,
    });
  }

  /// Whether adding more today is likely to pile up reviews.
  bool heavyDay(
    DateTime now, {
    required int newPerDay,
    required int maxReviews,
  }) =>
      newToday(now) >= 2 * newPerDay ||
      stats(now).dueToday >= (maxReviews > 0 ? maxReviews : 50);

  // ── What is left out ─────────────────────────────────────────────────

  static const skippedKey = 'skipped_kanji';

  /// Kanji unticked on their level's page: sessions leave them alone, their
  /// progress kept for when they are ticked again.
  Set<String> get skipped {
    final v = _meta.get(skippedKey);
    return v is List ? {for (final k in v) '$k'} : <String>{};
  }

  Future<void> setStudied(Iterable<String> kanji, bool studied) {
    final out = skipped;
    studied ? out.removeAll(kanji) : out.addAll(kanji);
    return _meta.put(skippedKey, out.toList());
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
    final out = skipped;
    for (final key in _cards.keys) {
      if (out.contains(key)) continue;
      final v = _cards.get(key);
      if (v is! Map) continue;
      final d = SrsCard.fromJson(v).due;
      if (d != null && d.isAfter(now) && (best == null || d.isBefore(best))) {
        best = d;
      }
    }
    return best;
  }

  // ── Daily streak ──────────────────────────────────────────────────────

  static String _isoDay(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-'
      '${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';

  Set<String> get _studyDays {
    final v = _meta.get('study_days');
    return v is List ? v.map((e) => e.toString()).toSet() : <String>{};
  }

  /// Counts [now] as a day on which you studied (a review or a quiz).
  Future<void> markStudied(DateTime now) async {
    final days = _studyDays;
    if (!days.add(_isoDay(now))) return;
    // Every day is kept: the total counts them all, and even ten years of
    // dates is only a few dozen kilobytes.
    await _meta.put('study_days', days.toList()..sort());
  }

  /// Total number of days you studied.
  int get totalDays => _studyDays.length;

  /// Whether each of the last [count] days (oldest first, ending today) was a
  /// study day.
  List<bool> lastDays(DateTime now, {int count = 7}) {
    final days = _studyDays;
    final today = DateTime(now.year, now.month, now.day);
    return [
      for (var i = count - 1; i >= 0; i--)
        days.contains(
          _isoDay(DateTime(today.year, today.month, today.day - i)),
        ),
    ];
  }

  /// Days in a row you studied. One missed day between two study days is
  /// forgiven; two in a row end the streak. Today does not count against you
  /// until it is over.
  int streak(DateTime now) {
    final days = _studyDays;
    var d = DateTime(now.year, now.month, now.day);
    bool has(DateTime x) => days.contains(_isoDay(x));
    DateTime before(DateTime x) => DateTime(x.year, x.month, x.day - 1);

    if (!has(d)) d = before(d);
    var count = 0;
    while (true) {
      if (has(d)) {
        count++;
        d = before(d);
      } else if (has(before(d))) {
        d = before(d); // a single forgiven day
      } else {
        return count;
      }
    }
  }

  static String _dayKey(DateTime d) => '${d.year}-${d.month}-${d.day}';
}
