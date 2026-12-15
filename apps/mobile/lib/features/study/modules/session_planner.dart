import 'package:kippu_srs/kippu_srs.dart';
import '../models/kanji.dart';
import '../repositories/srs_repository.dart';
import 'module_repository.dart';
import 'study_module.dart';

/// A kanji and its memory state, waiting to be studied.
class PlanItem {
  const PlanItem(this.kanji, this.card);
  final Kanji kanji;
  final SrsCard card;
}

/// What a study session would hold if it started now. The home screen and the
/// session both read it, so what is promised is what is delivered.
class SessionPlan {
  const SessionPlan({
    this.reviews = const [],
    this.fresh = const [],
    this.quizIndex,
    this.levelLocked = false,
    this.limitReached = false,
  });

  /// Cards due by the end of today, oldest first. Those from earlier days
  /// stop at the daily cap; the rest wait.
  final List<PlanItem> reviews;

  /// New kanji that would be introduced.
  final List<PlanItem> fresh;

  /// The module whose quiz is holding back new kanji, once every one of its
  /// kanji has been learned (before that, the daily limit is the only brake).
  final int? quizIndex;

  /// The session is for a level that stays closed until N5 is complete.
  final bool levelLocked;

  /// There are new kanji to learn, but today's limit is used up.
  final bool limitReached;

  bool get hasWork => reviews.isNotEmpty || fresh.isNotEmpty;
}

/// Plans a session over the levels in [kanji] (level name to its kanji).
SessionPlan planSession({
  required Map<String, List<Kanji>> kanji,
  required List<StudyModule> modules,
  required ModuleRepository repo,
  required SrsRepository srs,
  required int newPerDay,
  required int maxReviews,
  required DateTime now,
}) {
  final endOfToday = SrsRepository.endOfDay(now);
  final open = repo.openKanji(modules);
  final n5Done = modules.isEmpty || repo.allPassed(modules);
  final order = <String, int>{
    for (var i = 0; i < modules.length; i++)
      for (var j = 0; j < modules[i].kanji.length; j++)
        modules[i].kanji[j]: i * 100 + j,
  };

  final due = <PlanItem>[];
  final fresh = <PlanItem>[];
  // [maxReviews] is for the whole day; 0 means no limit.
  final done = srs.reviewsToday(now);
  var allowance = newPerDay;
  if (maxReviews > 0) {
    // Reviews come first: new kanji only fill the room they leave.
    final room = maxReviews - done - srs.reviewsWaiting(now);
    if (room < allowance) allowance = room < 0 ? 0 : room;
  }
  var budget = allowance + srs.bonusToday(now) - srs.newToday(now);
  if (budget < 0) budget = 0;
  var held = false;
  var overLimit = false;
  final skipped = srs.skipped;

  for (final MapEntry(key: level, value: list) in kanji.entries) {
    // In N5, new kanji follow the order of the modules.
    final kanjis = level == 'N5' && order.isNotEmpty
        ? (List.of(list)..sort(
            (a, b) =>
                (order[a.kanji] ?? 9999).compareTo(order[b.kanji] ?? 9999),
          ))
        : list;
    for (final k in kanjis) {
      if (skipped.contains(k.kanji)) continue;
      final card = srs.get(k.kanji);
      if (card.isNew) {
        // Kanji of modules whose quiz is not passed yet stay closed.
        final locked = level == 'N5'
            ? order.isNotEmpty && !open.contains(k.kanji)
            : !n5Done;
        if (locked) {
          held = true;
        } else if (fresh.length < budget) {
          fresh.add(PlanItem(k, card));
        } else {
          overLimit = true;
        }
      } else if (card.due != null && card.due!.isBefore(endOfToday)) {
        due.add(PlanItem(k, card));
      }
    }
  }
  due.sort((a, b) => a.card.due!.compareTo(b.card.due!));
  // What was already seen today always comes back; the cap is on the rest.
  var places = maxReviews > 0 ? maxReviews - done : due.length;
  due.removeWhere(
    (item) => SrsRepository.isReview(item.card, now) && places-- <= 0,
  );

  int? quizIndex;
  if (held) {
    for (var i = 0; i < modules.length; i++) {
      if (repo.progress(modules[i].id).passed) continue;
      final wanted = [
        for (final k in modules[i].kanji)
          if (!skipped.contains(k)) k,
      ];
      if (srs.seenAmong(wanted) >= wanted.length) quizIndex = i;
      break;
    }
  }

  return SessionPlan(
    reviews: due,
    fresh: fresh,
    quizIndex: quizIndex,
    levelLocked: !n5Done && !kanji.containsKey('N5'),
    limitReached: fresh.isEmpty && overLimit,
  );
}
