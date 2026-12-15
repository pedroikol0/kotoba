import 'dart:math' as math;

import 'package:kippu_srs/kippu_srs.dart';
import 'package:test/test.dart';

/// Checks the scheduler against the FSRS-4.5 formulas written out
/// independently (https://github.com/open-spaced-repetition/fsrs4anki/wiki/The-Algorithm).
void main() {
  final w = fsrs45Weights;
  final t0 = DateTime(2026, 1, 1, 9);

  test('default weights are the published FSRS-4.5 ones', () {
    expect(w, [
      0.4872, 1.4003, 3.7145, 13.8206, 5.1618, 1.2298, 0.8975, 0.031, //
      1.6474, 0.1367, 1.0461, 2.1072, 0.0793, 0.3246, 1.587, 0.2272, 2.8755,
    ]);
  });

  test('first review sets stability w[G-1] and difficulty w4 - w5(G-3)', () {
    final s = Scheduler();
    for (final r in Rating.values) {
      final g = r.index + 1;
      final c = s.review(const SrsCard.fresh(), r, t0);
      expect(c.stability, closeTo(math.max(w[g - 1], 0.1), 1e-9));
      expect(c.difficulty, closeTo((w[4] - w[5] * (g - 3)).clamp(1, 10), 1e-9));
    }
  });

  test('at 90% retention the interval equals the stability (rounded)', () {
    final good = Scheduler().review(const SrsCard.fresh(), Rating.good, t0);
    expect(good.due!.difference(t0).inDays, 4); // round(3.7145)
  });

  test('recall stability matches the FSRS-4.5 formula', () {
    final s = Scheduler();
    final first = s.review(const SrsCard.fresh(), Rating.good, t0);
    const elapsedDays = 4;
    final now = first.due!;
    final got = s.review(first, Rating.good, now);

    final S = first.stability, D = first.difficulty;
    final R = math.pow(1 + 19 / 81 * elapsedDays / S, -0.5);
    final expected = S *
        (1 +
            math.exp(w[8]) *
                (11 - D) *
                math.pow(S, -w[9]) *
                (math.exp((1 - R) * w[10]) - 1));
    expect(got.stability, closeTo(expected, 1e-9));

    final nextD = w[7] * w[4] + (1 - w[7]) * (D - w[6] * (3 - 3));
    expect(got.difficulty, closeTo(nextD, 1e-9));
  });

  test('hard and easy apply w15 and w16 to the growth term', () {
    final s = Scheduler();
    final first = s.review(const SrsCard.fresh(), Rating.good, t0);
    final now = first.due!;
    final S = first.stability, D = first.difficulty;
    final R = math.pow(1 + 19 / 81 * 4 / S, -0.5);
    double grow(double m) =>
        S *
        (1 +
            math.exp(w[8]) *
                (11 - D) *
                math.pow(S, -w[9]) *
                (math.exp((1 - R) * w[10]) - 1) *
                m);
    expect(s.review(first, Rating.hard, now).stability,
        closeTo(grow(w[15]), 1e-9));
    expect(s.review(first, Rating.easy, now).stability,
        closeTo(grow(w[16]), 1e-9));
  });

  test('forgetting stability matches the FSRS-4.5 formula', () {
    final s = Scheduler();
    final first = s.review(const SrsCard.fresh(), Rating.good, t0);
    final now = first.due!;
    final got = s.review(first, Rating.again, now);
    final S = first.stability, D = first.difficulty;
    final R = math.pow(1 + 19 / 81 * 4 / S, -0.5);
    final expected = math.min(
      w[11] *
          math.pow(D, -w[12]) *
          (math.pow(S + 1, w[13]) - 1) *
          math.exp((1 - R) * w[14]),
      S,
    );
    expect(got.stability, closeTo(expected, 1e-9));
    expect(got.lapses, 1);
  });
}
