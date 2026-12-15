import 'package:kippu_srs/kippu_srs.dart';
import 'package:test/test.dart';

void main() {
  final s = Scheduler(ladder: const [1, 3, 7]);
  final t0 = DateTime(2026, 1, 1, 9);
  const day = Duration(days: 1);

  /// A card learned on [t0]: seen, then seen again.
  SrsCard learned() {
    final first = s.review(const SrsCard.fresh(), Rating.good, t0);
    return s.review(first, Rating.good, first.due!);
  }

  test('a new card comes back the same day first', () {
    final c = s.review(const SrsCard.fresh(), Rating.good, t0);
    expect(c.phase, CardPhase.learning);
    expect(c.due, t0.add(const Duration(minutes: 10)));
  });

  test('then on days 1, 3 and 7, and after that the model decides', () {
    var c = learned();
    final start = c.lastReview!;
    final days = <int>[];
    for (var i = 0; i < 3; i++) {
      days.add(c.due!.difference(start).inDays);
      c = s.review(c, Rating.good, c.due!);
    }
    expect(days, [1, 3, 7]);
    expect(c.rung, 0);
    expect(c.due!.difference(c.lastReview!), greaterThan(day * 7));
  });

  test('a miss on the ladder starts it again', () {
    var c = learned();
    c = s.review(c, Rating.good, c.due!);
    c = s.review(c, Rating.again, c.due!);
    expect(c.phase, CardPhase.relearning);
    c = s.review(c, Rating.good, c.due!);
    expect(c.rung, 1);
    expect(c.due!.difference(c.lastReview!), day);
  });

  test('easy and cards from before the ladder stay off it', () {
    final easy = s.review(const SrsCard.fresh(), Rating.easy, t0);
    expect(easy.rung, 0);
    expect(easy.phase, CardPhase.review);

    final old = Scheduler().review(const SrsCard.fresh(), Rating.good, t0);
    final next = s.review(old, Rating.good, old.due!);
    expect(next.rung, 0);
    expect(next.due!.difference(old.due!), greaterThan(day * 7));
  });

  test('the rung survives storage', () {
    final c = learned();
    expect(SrsCard.fromJson(c.toJson()).rung, 1);
    expect(SrsCard.isValidJson(c.toJson()), isTrue);
  });
}
