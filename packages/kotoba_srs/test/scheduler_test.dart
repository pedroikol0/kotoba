import 'package:kotoba_srs/kotoba_srs.dart';
import 'package:test/test.dart';

void main() {
  final s = Scheduler();
  final t0 = DateTime(2026, 1, 1, 9);

  group('retrievability', () {
    test('is 90% when elapsed time equals stability', () {
      for (final stability in [0.5, 1.0, 7.0, 90.0, 400.0]) {
        expect(s.retrievability(stability, stability), closeTo(0.9, 1e-9));
      }
    });

    test('is 100% at time zero and falls over time', () {
      expect(s.retrievability(5, 0), 1.0);
      expect(s.retrievability(5, 10), lessThan(s.retrievability(5, 5)));
    });
  });

  group('first review of a new card', () {
    test('again keeps it in learning and brings it back in the same session',
        () {
      final c = s.review(const SrsCard.fresh(), Rating.again, t0);
      expect(c.phase, CardPhase.learning);
      expect(c.due, t0.add(const Duration(minutes: 10)));
      expect(c.reps, 1);
    });

    test('hard < good < easy intervals, all at least a day', () {
      final p = s.preview(const SrsCard.fresh(), t0);
      expect(p[Rating.again]!, lessThan(const Duration(hours: 1)));
      expect(p[Rating.hard]!, greaterThanOrEqualTo(const Duration(days: 1)));
      expect(p[Rating.good]!, greaterThan(p[Rating.hard]!));
      expect(p[Rating.easy]!, greaterThan(p[Rating.good]!));
    });

    test('good graduates to review with a few days interval', () {
      final c = s.review(const SrsCard.fresh(), Rating.good, t0);
      expect(c.phase, CardPhase.review);
      expect(c.due!.difference(t0).inDays, inInclusiveRange(3, 5));
    });

    test('difficulty is higher when the first answer is harder', () {
      double d(Rating r) => s.review(const SrsCard.fresh(), r, t0).difficulty;
      expect(d(Rating.again), greaterThan(d(Rating.hard)));
      expect(d(Rating.hard), greaterThan(d(Rating.good)));
      expect(d(Rating.good), greaterThan(d(Rating.easy)));
    });
  });

  group('reviewing a known card', () {
    SrsCard learned() => s.review(const SrsCard.fresh(), Rating.good, t0);

    test('answering good on time grows the stability', () {
      final c = learned();
      final next = s.review(c, Rating.good, c.due!);
      expect(next.stability, greaterThan(c.stability));
      expect(next.due!.isAfter(c.due!), isTrue);
    });

    test('intervals are ordered hard < good < easy', () {
      final c = learned();
      final p = s.preview(c, c.due!);
      expect(p[Rating.hard]!, lessThan(p[Rating.good]!));
      expect(p[Rating.good]!, lessThan(p[Rating.easy]!));
    });

    test('again is a lapse: relearning, shorter stability, back in 10 minutes',
        () {
      final c = learned();
      final lapsed = s.review(c, Rating.again, c.due!);
      expect(lapsed.phase, CardPhase.relearning);
      expect(lapsed.lapses, 1);
      expect(lapsed.stability, lessThanOrEqualTo(c.stability));
      expect(lapsed.due!.difference(c.due!), const Duration(minutes: 10));
    });

    test('relearning graduates after a successful answer', () {
      final c = learned();
      final lapsed = s.review(c, Rating.again, c.due!);
      final back = s.review(lapsed, Rating.good, lapsed.due!);
      expect(back.phase, CardPhase.review);
      expect(back.due!.difference(lapsed.due!).inDays, greaterThanOrEqualTo(1));
    });

    test('a late, harder-to-recall success is rewarded more than an early one',
        () {
      final c = learned();
      final early =
          s.review(c, Rating.good, c.due!.subtract(const Duration(days: 2)));
      final late =
          s.review(c, Rating.good, c.due!.add(const Duration(days: 10)));
      expect(late.stability, greaterThan(early.stability));
    });

    test('difficulty always stays within 1..10', () {
      var c = const SrsCard.fresh();
      var now = t0;
      for (var i = 0; i < 60; i++) {
        c = s.review(c, i.isEven ? Rating.again : Rating.hard, now);
        now = c.due!;
        expect(c.difficulty, inInclusiveRange(1, 10));
      }
      for (var i = 0; i < 60; i++) {
        c = s.review(c, Rating.easy, now);
        now = c.due!;
        expect(c.difficulty, inInclusiveRange(1, 10));
      }
    });
  });

  group('over a whole learning history', () {
    test('answering good every time spaces reviews further and further apart',
        () {
      var c = const SrsCard.fresh();
      var now = t0;
      var previous = Duration.zero;
      for (var i = 0; i < 8; i++) {
        c = s.review(c, Rating.good, now);
        final gap = c.due!.difference(now);
        expect(gap, greaterThan(previous), reason: 'review ${i + 1}');
        previous = gap;
        now = c.due!;
      }
      expect(previous.inDays, greaterThan(100));
    });

    test('intervals never exceed the maximum', () {
      final capped = Scheduler(maxIntervalDays: 30);
      var c = const SrsCard.fresh();
      var now = t0;
      for (var i = 0; i < 12; i++) {
        c = capped.review(c, Rating.easy, now);
        expect(c.due!.difference(now).inDays, lessThanOrEqualTo(30));
        now = c.due!;
      }
    });

    test('a higher desired retention schedules reviews sooner', () {
      final strict = Scheduler(desiredRetention: 0.97);
      final relaxed = Scheduler(desiredRetention: 0.8);
      final a = strict.review(const SrsCard.fresh(), Rating.good, t0);
      final b = relaxed.review(const SrsCard.fresh(), Rating.good, t0);
      expect(a.due!.isBefore(b.due!), isTrue);
    });
  });

  group('recallNow', () {
    test('is null for a new card and ~90% when due', () {
      expect(s.recallNow(const SrsCard.fresh(), t0), isNull);
      final c = s.review(const SrsCard.fresh(), Rating.good, t0);
      final r = s.recallNow(c, c.due!)!;
      expect(r, closeTo(0.9, 0.02));
    });
  });

  group('SrsCard', () {
    test('survives a JSON round trip', () {
      final c = s.review(
        s.review(const SrsCard.fresh(), Rating.good, t0),
        Rating.hard,
        t0.add(const Duration(days: 4)),
      );
      final back = SrsCard.fromJson(c.toJson());
      expect(back.phase, c.phase);
      expect(back.stability, c.stability);
      expect(back.difficulty, c.difficulty);
      expect(back.due, c.due);
      expect(back.lastReview, c.lastReview);
      expect(back.reps, c.reps);
      expect(back.lapses, c.lapses);
    });

    test('unknown or empty data reads as a new card', () {
      final c = SrsCard.fromJson({});
      expect(c.isNew, isTrue);
      expect(c.due, isNull);
    });
  });

  test('a stored value of the wrong type is read as missing', () {
    final card = SrsCard.fromJson(const {
      'phase': 'review',
      'stability': 'x',
      'due': 'soon',
      'lastReview': 9000000000000000000,
      'reps': 'x',
      'lapses': double.infinity,
    });
    expect(card.phase, CardPhase.review);
    expect(card.stability, 0);
    expect(card.due, isNull);
    expect(card.lastReview, isNull);
    expect(card.reps, 0);
    expect(card.lapses, 0);
  });

  test('isValidJson accepts what toJson writes and nothing looser', () {
    final good = const SrsCard.fresh().toJson();
    expect(SrsCard.isValidJson(good), isTrue);
    expect(SrsCard.isValidJson(null), isFalse);
    expect(SrsCard.isValidJson({...good, 'reps': -1}), isFalse);
    expect(SrsCard.isValidJson({...good, 'due': 1.5}), isFalse);
    expect(SrsCard.isValidJson({...good, 'phase': 'x'}), isFalse);
  });
}
