// The level exam: a sound question bank, fair scoring and what passing does.
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:hive/hive.dart';
import 'package:kippu_srs/kippu_srs.dart';
import 'package:kippu/features/settings/progress_backup.dart';
import 'package:kippu/features/study/exam/exam.dart';
import 'package:kippu/features/study/exam/exam_repository.dart';
import 'package:kippu/features/study/modules/module_repository.dart';
import 'package:kippu/features/study/modules/study_module.dart';
import 'package:kippu/features/study/repositories/srs_repository.dart';
import 'package:test/test.dart';

void main() {
  List<String> kanjiOf(String level) => [
    for (final k
        in jsonDecode(File('assets/kanji/$level.json').readAsStringSync())
            as List)
      k['kanji'] as String,
  ];
  ExamBank bankOf(String level) =>
      ExamBank.parse(File('assets/exams/$level.json').readAsStringSync());

  final bank = bankOf('n5');
  final n5 = kanjiOf('n5');

  for (final level in ['n5', 'n4', 'n3', 'n2']) {
    final bank = bankOf(level);
    final allowed = {
      for (final l in ['n5', 'n4', 'n3', 'n2'].takeWhile((l) => l != level))
        ...kanjiOf(l),
      ...kanjiOf(level),
    };
    group('$level question bank', () {
      test('has enough of each part for several different exams', () {
        for (final s in ExamSection.values) {
          final n = bank.questions.where((q) => q.section == s).length;
          expect(n, greaterThanOrEqualTo(s.size * 2), reason: s.name);
        }
      });

      test('every question has four different options', () {
        for (final q in bank.questions) {
          expect(q.options.toSet().length, 4, reason: q.sentence);
        }
      });

      test('uses no kanji above the level', () {
        final kanji = RegExp('[一-鿿]');
        for (final q in bank.questions) {
          // Wrong spellings in the writing part may be any look-alike.
          final text = [
            q.passage,
            q.sentence,
            q.answer,
            if (q.section != ExamSection.writing) ...q.options,
          ].join();
          for (final m in kanji.allMatches(text)) {
            expect(allowed, contains(m[0]), reason: q.sentence);
          }
        }
      });

      test('marks the word asked about, and only where one is asked', () {
        for (final q in bank.questions) {
          final marked =
              q.section == ExamSection.reading ||
              q.section == ExamSection.writing;
          expect(q.sentence.contains('【'), marked, reason: q.sentence);
          expect(q.passage.isNotEmpty, q.section == ExamSection.passage);
        }
      });
    });
  }

  test('an exam draws 35 questions with the answer anywhere', () {
    final exam = buildExam(bank, Random(1));
    expect(exam.length, 35);
    for (final s in ExamSection.values) {
      expect(exam.where((q) => q.section == s).length, s.size);
    }
    expect(exam.map((q) => q.correct).toSet().length, greaterThan(1));
    expect(exam.map((q) => q.sentence + q.passage).toSet().length, 35);
  });

  /// Answers everything right except the first questions of each section
  /// given in [wrong].
  ExamResult answer(List<ExamQuestion> exam, Map<ExamSection, int> wrong) {
    final left = Map.of(wrong);
    return ExamResult(exam, [
      for (final q in exam)
        if ((left[q.section] ?? 0) > 0)
          (left.update(q.section, (n) => n - 1), (q.correct + 1) % 4).$2
        else
          q.correct,
    ]);
  }

  test('passing needs 80% and half of every part', () {
    final exam = buildExam(bank, Random(1));
    const reading = ExamSection.reading, writing = ExamSection.writing;
    expect(answer(exam, {reading: 4, writing: 3}).passed, isTrue); // 28/35
    expect(answer(exam, {reading: 4, writing: 4}).passed, isFalse); // 27/35
    // Only two of the five short texts, though 32 of 35 overall.
    expect(answer(exam, {ExamSection.passage: 3}).passed, isFalse);
  });

  group('after the exam', () {
    late Directory dir;
    late Box meta, cards;
    late SrsRepository srs;
    late ModuleRepository moduleRepo;
    late List<StudyModule> modules;
    late ExamRepository exams;
    final now = DateTime(2026, 5, 10, 9);

    setUp(() async {
      dir = Directory.systemTemp.createTempSync('kippu_exam');
      Hive.init(dir.path);
      meta = await Hive.openBox('meta');
      cards = await Hive.openBox('cards');
      srs = SrsRepository(cards: cards, meta: meta);
      moduleRepo = ModuleRepository(
        loadAsset: (p) => File(p).readAsString(),
        meta: meta,
      );
      modules = await moduleRepo.load();
      exams = ExamRepository(meta: meta);
    });
    tearDown(() async {
      await Hive.close();
      dir.deleteSync(recursive: true);
    });

    Future<void> finish(ExamResult r) => exams.finish(
      level: 'N5',
      result: r,
      modules: modules,
      moduleRepo: moduleRepo,
      srs: srs,
      kanji: n5,
      now: now,
    );

    test('passing opens the level and takes its kanji as known', () async {
      await srs.put('一', const SrsCard(phase: CardPhase.learning, reps: 4));
      final result = answer(buildExam(bank, Random(3)), {
        ExamSection.reading: 3,
      });
      expect(result.missed, isNotEmpty);
      await finish(result);

      expect(moduleRepo.allPassed(modules), isTrue);
      expect(srs.get('一').reps, 4, reason: 'already being studied');
      for (final k in n5.where((k) => k != '一')) {
        expect(srs.get(k).isNew, result.missed.contains(k), reason: k);
      }
      // Not all on the same day, and none for a month.
      final dues = [for (final k in n5.where((k) => k != '一')) ?srs.get(k).due]
        ..sort();
      expect(dues.first, now.add(const Duration(days: 30)));
      expect(dues.last, now.add(const Duration(days: 59)));
      expect(srs.newToday(now), 0);
    });

    test('only a passed exam gives a certificate', () async {
      await finish(
        answer(buildExam(bank, Random(3)), {
          for (final section in ExamSection.values) section: section.size,
        }),
      );
      expect(exams.certificates, isEmpty);

      final passed = answer(buildExam(bank, Random(3)), {
        ExamSection.reading: 3,
      });
      await finish(passed);
      final c = exams.certificates.single;
      expect((c.level, c.score, c.at), ('N5', passed.score, now));
    });

    test('failing changes no card and asks for a wait', () async {
      await finish(
        answer(buildExam(bank, Random(3)), {ExamSection.reading: 8}),
      );
      expect(cards.isEmpty, isTrue);
      expect(moduleRepo.allPassed(modules), isFalse);
      expect(exams.retryAt('N5', now), now.add(ExamRepository.cooldown));
      expect(exams.retryAt('N5', now.add(ExamRepository.cooldown)), isNull);
      // A clock set back does not lock the exam for longer.
      expect(
        exams.retryAt('N5', now.subtract(const Duration(days: 9))),
        isNull,
      );
    });

    test('a harder exam takes every level below, more spread out', () async {
      final all = [...n5, ...kanjiOf('n4'), ...kanjiOf('n3')];
      final exam = buildExam(bankOf('n3'), Random(3));
      await exams.finish(
        level: 'N3',
        result: answer(exam, {}),
        modules: modules,
        moduleRepo: moduleRepo,
        srs: srs,
        kanji: all,
        now: now,
      );
      expect(exams.passed('N5'), isTrue);
      expect(exams.passed('N3'), isTrue);
      expect(exams.passed('N2'), isFalse);
      expect(moduleRepo.allPassed(modules), isTrue);
      final perDay = <DateTime, int>{};
      for (final k in all) {
        final due = srs.get(k).due!;
        perDay[due] = (perDay[due] ?? 0) + 1;
      }
      expect(
        perDay.values.reduce(max),
        lessThanOrEqualTo(ExamRepository.reviewsPerDay),
      );
    });

    test('the attempt travels in a backup', () async {
      await finish(
        answer(buildExam(bank, Random(3)), {ExamSection.reading: 8}),
      );
      final text = ProgressBackup(cards: cards, meta: meta).export();
      expect(() => ProgressBackup.check(text), returnsNormally);
      expect(
        () => ProgressBackup.check(
          text.replaceFirst('"passed":false', '"passed":"no"'),
        ),
        throwsFormatException,
      );
    });
  });
}
