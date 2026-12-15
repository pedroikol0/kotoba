import 'dart:math' as math;

import 'card.dart';

/// FSRS-4.5 default parameters (w0..w16).
///
/// w0-w3: initial stability for again/hard/good/easy.
/// w4-w5: initial difficulty. w6-w7: difficulty update and mean reversion.
/// w8-w10: stability growth after a successful review.
/// w11-w14: stability after forgetting. w15: hard penalty. w16: easy bonus.
const List<double> fsrs45Weights = [
  0.4872, 1.4003, 3.7145, 13.8206, 5.1618, 1.2298, 0.8975, 0.031, //
  1.6474, 0.1367, 1.0461, 2.1072, 0.0793, 0.3246, 1.587, 0.2272, 2.8755,
];

/// Schedules reviews with the FSRS model of memory.
///
/// Every card has a *stability* (days until recall drops to 90%) and a
/// *difficulty*. After each review both are updated from how well the card
/// was remembered, and the next review is placed where recall is predicted to
/// fall to [desiredRetention].
class Scheduler {
  Scheduler({
    this.desiredRetention = 0.9,
    List<double> weights = fsrs45Weights,
    this.learningStep = const Duration(minutes: 10),
    this.maxIntervalDays = 36500,
    this.ladder = const [],
  }) : w = List.unmodifiable(weights) {
    assert(desiredRetention > 0.5 && desiredRetention < 1);
    assert(w.length == 17);
  }

  final double desiredRetention;
  final List<double> w;

  /// How soon a failed card comes back within the same session.
  final Duration learningStep;
  final int maxIntervalDays;

  /// Fixed days, counted from the day a card is learned, on which it comes
  /// back before the memory model takes over. With a ladder a new card is
  /// also shown once more the same day. Empty: the model decides from the
  /// start.
  final List<int> ladder;

  static const _decay = -0.5;
  static const _factor = 19 / 81;

  // ── memory model ──────────────────────────────────────────────────────

  /// Probability of recalling a card [elapsedDays] after its last review.
  double retrievability(double stability, double elapsedDays) =>
      math.pow(1 + _factor * elapsedDays / stability, _decay).toDouble();

  /// Days until recall falls to [desiredRetention].
  double _intervalFor(double stability) =>
      stability / _factor * (math.pow(desiredRetention, 1 / _decay) - 1);

  double _initStability(Rating r) => math.max(w[r.index], 0.1);

  double _initDifficulty(Rating r) => _clampD(w[4] - w[5] * (_grade(r) - 3));

  double _nextDifficulty(double d, Rating r) {
    final moved = d - w[6] * (_grade(r) - 3);
    return _clampD(w[7] * w[4] + (1 - w[7]) * moved);
  }

  double _recallStability(double d, double s, double rt, Rating r) {
    final hardPenalty = r == Rating.hard ? w[15] : 1.0;
    final easyBonus = r == Rating.easy ? w[16] : 1.0;
    return s *
        (1 +
            math.exp(w[8]) *
                (11 - d) *
                math.pow(s, -w[9]) *
                (math.exp((1 - rt) * w[10]) - 1) *
                hardPenalty *
                easyBonus);
  }

  double _forgetStability(double d, double s, double rt) =>
      w[11] *
      math.pow(d, -w[12]) *
      (math.pow(s + 1, w[13]) - 1) *
      math.exp((1 - rt) * w[14]);

  static int _grade(Rating r) => r.index + 1; // again=1 .. easy=4
  static double _clampD(double d) => d.clamp(1.0, 10.0);

  // ── scheduling ────────────────────────────────────────────────────────

  /// The card after being reviewed at [now] with [rating].
  SrsCard review(SrsCard card, Rating rating, DateTime now) {
    final next = _modelled(card, rating, now);
    // "Easy" means the card needs no drilling.
    if (ladder.isEmpty || rating == Rating.easy) return next.copyWith(rung: 0);

    SrsCard onRung(int rung, int days) => next.copyWith(
          phase: CardPhase.review,
          due: now.add(Duration(days: days)),
          rung: rung,
        );

    switch (card.phase) {
      case CardPhase.newCard:
        // Seen once: once more today before it counts as learned.
        return next.copyWith(
          phase: CardPhase.learning,
          due: now.add(learningStep),
          rung: 0,
        );
      case CardPhase.learning:
        return rating == Rating.again ? next : onRung(1, ladder.first);
      case CardPhase.review:
        // A mature card is left to the model, forgotten or not.
        if (card.rung == 0) return next;
        // Missed on the ladder: climb it again from the bottom.
        if (rating == Rating.again) return next.copyWith(rung: 1);
        if (card.rung >= ladder.length) return next.copyWith(rung: 0);
        return onRung(card.rung + 1, ladder[card.rung] - ladder[card.rung - 1]);
      case CardPhase.relearning:
        if (card.rung == 0 || rating == Rating.again) return next;
        return onRung(1, ladder.first);
    }
  }

  SrsCard _modelled(SrsCard card, Rating rating, DateTime now) {
    final reps = card.reps + 1;

    switch (card.phase) {
      case CardPhase.newCard:
      case CardPhase.learning:
        final s = _initStability(rating);
        final d = _initDifficulty(rating);
        if (rating == Rating.again) {
          return SrsCard(
            phase: CardPhase.learning,
            stability: s,
            difficulty: d,
            due: now.add(learningStep),
            lastReview: now,
            reps: reps,
            lapses: card.lapses,
          );
        }
        return SrsCard(
          phase: CardPhase.review,
          stability: s,
          difficulty: d,
          due: now.add(Duration(days: _firstIntervals()[rating]!)),
          lastReview: now,
          reps: reps,
          lapses: card.lapses,
        );

      case CardPhase.review:
        final elapsed = _elapsedDays(card, now);
        final rt = retrievability(card.stability, elapsed);
        final d = _nextDifficulty(card.difficulty, rating);
        if (rating == Rating.again) {
          final s = math.min(
            _forgetStability(card.difficulty, card.stability, rt),
            card.stability,
          );
          return SrsCard(
            phase: CardPhase.relearning,
            stability: math.max(s, 0.1),
            difficulty: d,
            due: now.add(learningStep),
            lastReview: now,
            reps: reps,
            lapses: card.lapses + 1,
          );
        }
        final stabilities = {
          for (final r in [Rating.hard, Rating.good, Rating.easy])
            r: _recallStability(card.difficulty, card.stability, rt, r),
        };
        final days = _orderedIntervals(stabilities);
        return SrsCard(
          phase: CardPhase.review,
          stability: stabilities[rating]!,
          difficulty: d,
          due: now.add(Duration(days: days[rating]!)),
          lastReview: now,
          reps: reps,
          lapses: card.lapses,
        );

      case CardPhase.relearning:
        if (rating == Rating.again) {
          return card.copyWith(
            due: now.add(learningStep),
            lastReview: now,
            reps: reps,
          );
        }
        // Graduate back to review at the (already reduced) stability.
        return card.copyWith(
          phase: CardPhase.review,
          due: now.add(Duration(days: _days(card.stability))),
          lastReview: now,
          reps: reps,
        );
    }
  }

  /// How long until the card comes back for each possible rating.
  Map<Rating, Duration> preview(SrsCard card, DateTime now) => {
        for (final r in Rating.values)
          r: review(card, r, now).due!.difference(now),
      };

  /// Predicted probability of recalling [card] right now (null if new).
  double? recallNow(SrsCard card, DateTime now) {
    if (card.isNew || card.lastReview == null) return null;
    return retrievability(card.stability, _elapsedDays(card, now));
  }

  // ── helpers ───────────────────────────────────────────────────────────

  double _elapsedDays(SrsCard card, DateTime now) {
    final last = card.lastReview;
    if (last == null) return 0;
    return math.max(0, now.difference(last).inMinutes / (60 * 24));
  }

  int _days(double stability) =>
      _intervalFor(stability).round().clamp(1, maxIntervalDays);

  /// Intervals for hard/good/easy, forced to be strictly increasing.
  Map<Rating, int> _orderedIntervals(Map<Rating, double> stabilities) {
    final hard = _days(stabilities[Rating.hard]!);
    final good = math.max(_days(stabilities[Rating.good]!), hard + 1);
    final easy = math.max(_days(stabilities[Rating.easy]!), good + 1);
    return {
      Rating.hard: math.min(hard, maxIntervalDays),
      Rating.good: math.min(good, maxIntervalDays),
      Rating.easy: math.min(easy, maxIntervalDays),
    };
  }

  /// First-review intervals (days) for hard/good/easy, strictly increasing.
  Map<Rating, int> _firstIntervals() => _orderedIntervals({
        for (final r in [Rating.hard, Rating.good, Rating.easy])
          r: _initStability(r),
      });
}
