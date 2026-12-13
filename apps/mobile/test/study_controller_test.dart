import 'dart:convert';
import 'dart:io';

import 'package:hive/hive.dart';
import 'package:kotoba_srs/kotoba_srs.dart';
import 'package:mobile/features/settings/app_settings.dart';
import 'package:mobile/features/study/controllers/study_controller.dart';
import 'package:mobile/features/study/models/kanji.dart';
import 'package:mobile/features/study/modules/module_repository.dart';
import 'package:mobile/features/study/repositories/kanji_repository.dart';
import 'package:mobile/features/study/repositories/srs_repository.dart';
import 'package:test/test.dart';

/// A handful of made-up cards per level instead of the real files.
class _Kanji extends KanjiRepository {
  static const levels = {
    // Deliberately not in module order.
    'N5': ['d', 'c', 'b', 'a'],
    'N4': ['x', 'y'],
  };

  @override
  Future<List<Kanji>> loadJLPT(String level) async => [
    for (final k in levels[level] ?? const <String>[])
      Kanji(
        kanji: k,
        meanings: const ['m'],
        onyomi: const [],
        kunyomi: const [],
        strokes: 1,
        jlpt: level,
        radical: '',
        mainReading: k,
      ),
  ];
}

/// Two modules: a, b and then c, d.
final _modules = jsonEncode({
  'passMark': 5,
  'modules': [
    for (final (id, kanji) in [
      ('m1', ['a', 'b']),
      ('m2', ['c', 'd']),
    ])
      {
        'id': id,
        'name': id,
        'blurb': '',
        'kanji': kanji,
        'stories': <Object>[],
      },
  ],
});

void main() {
  late Directory dir;
  late Box meta, cards;
  late SrsRepository srs;
  late ModuleRepository modules;
  late AppSettings settings;
  var now = DateTime(2026, 5, 10, 9);

  setUp(() async {
    now = DateTime(2026, 5, 10, 9);
    dir = Directory.systemTemp.createTempSync('kotoba_study');
    Hive.init(dir.path);
    meta = await Hive.openBox('meta');
    cards = await Hive.openBox('cards');
    srs = SrsRepository(cards: cards, meta: meta);
    modules = ModuleRepository(loadAsset: (_) async => _modules, meta: meta);
    settings = AppSettings(meta);
  });
  tearDown(() async {
    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  StudyController controller({int newPerDay = 10}) => StudyController(
    _Kanji(),
    srs,
    modules: modules,
    settings: settings,
    newPerDay: newPerDay,
    clock: () => now,
  );

  SrsCard review(Duration dueIn) => SrsCard(
    phase: CardPhase.review,
    stability: 5,
    difficulty: 5,
    due: now.add(dueIn),
    lastReview: now.subtract(const Duration(days: 5)),
    reps: 2,
  );

  /// The kanji of the session in the order they come, without answering.
  List<String> order(StudyController c) {
    final out = <String>[];
    for (var i = 0; i < c.remaining; i++) {
      out.add(c.current!.kanji);
      c.skip();
    }
    return out;
  }

  test('new kanji come from the open module, in module order', () async {
    final c = controller();
    await c.start();
    expect(order(c), ['a', 'b']);
  });

  test('the daily limit counts what was already started today', () async {
    await srs.setNewToday(now, 1);
    final c = controller(newPerDay: 2);
    await c.start();
    expect(order(c), ['a']);
  });

  test('a learned module waits for its quiz before the next opens', () async {
    await srs.put('a', review(const Duration(days: 9)));
    await srs.put('b', review(const Duration(days: 9)));

    final c = controller();
    await c.start();
    expect(c.wasEmpty, isTrue);
    expect(c.lockedNote, contains('m1'));

    await modules.record('m1', 5, 0);
    await c.start();
    expect(order(c), ['c', 'd']);
    expect(c.lockedNote, isNull);
  });

  test('reviews come first, oldest first, up to the daily cap', () async {
    await srs.put('a', review(const Duration(hours: -1)));
    await srs.put('b', review(const Duration(days: -2)));
    await srs.put('x', review(const Duration(days: -1)));

    var c = controller(newPerDay: 0);
    await c.start();
    expect(order(c), ['b', 'x', 'a']);

    await settings.setMaxReviews(2);
    c = controller(newPerDay: 0);
    await c.start();
    expect(order(c), ['b', 'x']);
  });

  test('the mixed order spreads new cards through the reviews', () async {
    await modules.record('m1', 5, 0);
    await srs.put('a', review(const Duration(days: -2)));
    await srs.put('b', review(const Duration(days: -1)));
    await settings.setOrder(SessionOrder.mixed);

    final c = controller();
    await c.start();
    final got = order(c);
    expect(got.toSet(), {'a', 'b', 'c', 'd'});
    expect(got, ['a', 'c', 'b', 'd']);
  });

  test('a missed card comes back a few cards later', () async {
    await modules.record('m1', 5, 0);
    final c = controller();
    await c.start();
    c.rate(Rating.again);
    expect(order(c), ['b', 'c', 'd', 'a']);
  });

  test('a second answer for a card already answered is ignored', () async {
    final c = controller();
    await c.start();
    final shown = c.currentCard!;
    c.rate(Rating.good, kanji: 'a', card: shown);
    c.rate(Rating.good, kanji: 'a', card: shown);

    expect(c.answered, 1);
    expect(c.current!.kanji, 'b');
    expect(srs.get('b').isNew, isTrue);
  });

  test('this holds when the same kanji is shown again at once', () async {
    final c = controller(newPerDay: 1);
    await c.start();
    final shown = c.currentCard!;
    c.rate(Rating.again, kanji: 'a', card: shown);
    c.rate(Rating.again, kanji: 'a', card: shown);

    expect(c.answered, 1);
    expect(c.current!.kanji, 'a');
    expect(srs.get('a').reps, 1);
  });

  test('undoing a first answer forgets the card', () async {
    final c = controller();
    await c.start();
    c.rate(Rating.good);
    expect(srs.newToday(now), 1);
    c.undo();

    expect(c.current!.kanji, 'a');
    expect(c.answered, 0);
    expect(c.newStarted, 0);
    expect(srs.newToday(now), 0);
    expect(cards.containsKey('a'), isFalse);
  });

  test('undoing a review puts the old memory back', () async {
    final before = review(const Duration(days: -1));
    await srs.put('a', before);
    final c = controller(newPerDay: 0);
    await c.start();
    c.rate(Rating.again);
    c.undo();

    expect(c.remaining, 1);
    expect(srs.get('a').toJson(), before.toJson());
  });

  test('values of the wrong type do not stop a session', () async {
    await meta.put('new_day', '2026-5-10');
    await meta.put('new_count', '3');
    await meta.put('modules', {
      'm1': {'best': 'x', 'attempts': 'y', 'last': 'z'},
    });
    await cards.put('a', {'phase': 'review', 'reps': 'x', 'due': 'soon'});

    expect(() => srs.stats(now), returnsNormally);
    expect(() => srs.nextDue(now), returnsNormally);
    final c = controller();
    await c.start();
    expect(c.isLoading, isFalse);
    expect(modules.progress('m1').best, 0);
  });

  test(
    'a kanji already known leaves the limit and another takes its place',
    () async {
      final c = controller(newPerDay: 1);
      await c.start();
      c.markKnown(kanji: 'a', card: c.currentCard);

      expect(c.current!.kanji, 'b');
      expect(c.newStarted, 0);
      expect(srs.newToday(now), 0);
      final known = srs.get('a');
      expect(known.phase, CardPhase.review);
      expect(known.due, now.add(StudyController.knownInterval));

      c.undo();
      expect(order(c), ['a']);
      expect(cards.containsKey('a'), isFalse);
    },
  );

  test('only a new kanji can be marked as known', () async {
    await srs.put('a', review(const Duration(days: -1)));
    final c = controller(newPerDay: 0);
    await c.start();
    c.markKnown();
    expect(c.answered, 0);
    expect(c.current!.kanji, 'a');
  });

  test('knowing a whole module leads to its quiz', () async {
    final c = controller();
    await c.start();
    c.markKnown();
    c.markKnown();
    expect(c.isFinished, isTrue);
    await c.start();
    expect(c.quizIndex, 0);
  });

  test('learn more goes past the daily limit, for that day only', () async {
    final c = controller(newPerDay: 1);
    await c.start();
    c.rate(Rating.easy);
    expect(c.canLearnMore, isTrue);

    await c.learnMore();
    expect(order(c), ['b']);
    c.rate(Rating.easy);
    expect(c.canLearnMore, isFalse, reason: 'the module is used up');

    now = now.add(const Duration(days: 1));
    expect(srs.bonusToday(now), 0);
  });

  test('a limit lowered during the day does not swallow the extra', () async {
    await srs.setNewToday(now, 10);
    await srs.learnMore(now, newPerDay: 3);
    expect(3 + srs.bonusToday(now) - srs.newToday(now), 5);
  });
}
