import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:test/test.dart';
import 'package:hive/hive.dart';
import 'package:mobile/features/study/modules/module_repository.dart';
import 'package:mobile/features/study/modules/quiz.dart';
import 'package:mobile/features/study/modules/study_module.dart';
import 'package:mobile/features/study/repositories/srs_repository.dart';

List<StudyModule> loadModules() {
  final json = jsonDecode(File('assets/modules/n5.json').readAsStringSync());
  return [
    for (final m in json['modules'] as List)
      StudyModule.fromJson(m as Map<String, dynamic>),
  ];
}

void main() {
  final modules = loadModules();

  test('every story has six blanks and every module five stories', () {
    expect(modules, hasLength(8));
    for (final m in modules) {
      expect(m.stories, hasLength(5), reason: m.id);
      for (final s in m.stories) {
        expect(s.blanks, hasLength(6), reason: '${m.id}: ${s.title}');
      }
    }
  });

  test('modules cover the 79 N5 kanji exactly once', () {
    final all = [for (final m in modules) ...m.kanji];
    expect(all.length, 79);
    expect(all.toSet().length, 79);
  });

  test('every question has four distinct options with one right answer', () {
    final rng = Random(1);
    for (var i = 0; i < modules.length; i++) {
      final pool = [
        for (var j = 0; j <= i; j++)
          for (final s in modules[j].stories) ...s.blanks,
      ];
      for (final s in modules[i].stories) {
        for (final q in buildQuiz(s, pool, rng)) {
          expect(q.options.toSet().length, q.options.length);
          expect(q.options.length, 4, reason: '${modules[i].id}: ${s.title}');
          expect(q.options[q.correct], q.answer);
        }
      }
    }
  });

  test('kanji questions never offer a word read the same way', () {
    final rng = Random(2);
    final pool = [
      for (final m in modules)
        for (final s in m.stories) ...s.blanks,
    ];
    for (final m in modules) {
      for (final s in m.stories) {
        for (final q in buildQuiz(s, pool, rng)) {
          if (q.blank.type != BlankType.kanji) continue;
          for (final o in q.options) {
            if (o == q.blank.word) continue;
            final same = pool.where(
              (b) => b.word == o && b.reading == q.blank.reading,
            );
            expect(same, isEmpty, reason: '$o vs ${q.blank.word}');
          }
        }
      }
    }
  });

  group('progress, unlocking and streak', () {
    late Directory dir;
    late Box meta;

    setUp(() async {
      dir = Directory.systemTemp.createTempSync('kotoba_test');
      Hive.init(dir.path);
      meta = await Hive.openBox('m${DateTime.now().microsecondsSinceEpoch}');
    });
    tearDown(() async {
      await meta.deleteFromDisk();
      dir.deleteSync(recursive: true);
    });

    test('a module opens only after the previous quiz is passed', () async {
      final repo = ModuleRepository(
        loadAsset: (p) async => File(p).readAsStringSync(),
        meta: meta,
      );
      expect(repo.isUnlocked(modules, 0), isTrue);
      expect(repo.isUnlocked(modules, 1), isFalse);
      await repo.record(modules[0].id, 4, 0);
      expect(repo.isUnlocked(modules, 1), isFalse);
      expect(repo.progress(modules[0].id).best, 4);
      await repo.record(modules[0].id, 5, 1);
      expect(repo.isUnlocked(modules, 1), isTrue);
      await repo.record(modules[0].id, 2, 2); // a worse try keeps the pass
      expect(repo.progress(modules[0].id).passed, isTrue);
      expect(repo.progress(modules[0].id).best, 5);
      expect(repo.openKanji(modules), containsAll(modules[1].kanji));
      expect(repo.openKanji(modules), isNot(contains(modules[2].kanji.first)));
    });

    test('streak forgives one missed day, not two', () async {
      final srs = SrsRepository(cards: meta, meta: meta);
      final today = DateTime(2026, 5, 10);
      DateTime day(int back) => DateTime(2026, 5, 10 - back);

      expect(srs.streak(today), 0);
      await srs.markStudied(day(0));
      expect(srs.streak(today), 1);
      await srs.markStudied(day(1));
      await srs.markStudied(day(3)); // day 2 missed: forgiven
      expect(srs.streak(today), 3);
      await srs.markStudied(day(6)); // days 4 and 5 missed: breaks
      expect(srs.streak(today), 3);
      expect(srs.lastDays(today), [
        true,
        false,
        false,
        true,
        false,
        true,
        true,
      ]);
      expect(srs.totalDays, 4);
    });

    test('the total counts every day, past a year too', () async {
      final srs = SrsRepository(cards: meta, meta: meta);
      for (var i = 0; i < 451; i++) {
        await srs.markStudied(DateTime(2025, 1, 1 + i));
      }
      expect(srs.totalDays, 451);
    });

    test('today not studied yet does not break yesterday\'s streak', () async {
      final srs = SrsRepository(cards: meta, meta: meta);
      await srs.markStudied(DateTime(2026, 5, 9));
      await srs.markStudied(DateTime(2026, 5, 8));
      expect(srs.streak(DateTime(2026, 5, 10)), 2);
      expect(srs.streak(DateTime(2026, 5, 11)), 2); // one miss forgiven
      expect(srs.streak(DateTime(2026, 5, 12)), 0); // two misses
    });
  });
}
