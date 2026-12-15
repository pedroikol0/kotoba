import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kippu/features/study/models/kanji.dart';
import 'package:kippu/features/study/modules/module_repository.dart';
import 'package:kippu/features/study/modules/session_planner.dart';
import 'package:kippu/features/study/repositories/srs_repository.dart';
import 'package:kippu_srs/kippu_srs.dart';

Kanji _kanji(int i) => Kanji(
  kanji: String.fromCharCode(0x4E00 + i),
  meanings: const ['x'],
  onyomi: const [],
  kunyomi: const [],
  strokes: 1,
  jlpt: 'N5',
  words: const [],
  mainReading: '',
  radical: '',
);

void main() {
  final now = DateTime(2026, 3, 10, 12);
  late Box cards;
  late SrsRepository srs;

  setUp(() async {
    cards = await Hive.openBox('cap_cards', bytes: Uint8List(0));
    final meta = await Hive.openBox('cap_meta', bytes: Uint8List(0));
    srs = SrsRepository(cards: cards, meta: meta);
  });
  tearDown(Hive.close);

  Future<void> due(int count) async {
    for (var i = 0; i < count; i++) {
      await srs.put(
        _kanji(i).kanji,
        SrsCard(
          phase: CardPhase.review,
          stability: 3,
          difficulty: 5,
          due: now.subtract(const Duration(days: 1)),
          lastReview: now.subtract(const Duration(days: 4)),
          reps: 1,
        ),
      );
    }
  }

  SessionPlan plan() => planSession(
    kanji: {'N5': List.generate(80, _kanji)},
    modules: const [],
    repo: ModuleRepository(loadAsset: (_) async => '[]', meta: cards),
    srs: srs,
    newPerDay: 5,
    maxReviews: 20,
    now: now,
  );

  test('a quiet day brings the five new kanji', () async {
    await due(10);
    expect(plan().reviews, hasLength(10));
    expect(plan().fresh, hasLength(5));
  });

  test('new kanji shrink to the room the reviews leave', () async {
    await due(18);
    expect(plan().fresh, hasLength(2));
  });

  test('over the cap the oldest twenty come and no new kanji', () async {
    await due(30);
    expect(plan().reviews, hasLength(20));
    expect(plan().fresh, isEmpty);
    expect(plan().limitReached, isTrue);
  });

  test('reviews already done today count against the cap', () async {
    await due(10);
    await srs.setReviewsToday(now, 20);
    expect(plan().reviews, isEmpty);
    expect(plan().fresh, isEmpty);
  });

  test('a kanji seen today comes back even with the day full', () async {
    await srs.setReviewsToday(now, 20);
    await srs.put(
      _kanji(0).kanji,
      SrsCard(
        phase: CardPhase.learning,
        stability: 1,
        difficulty: 5,
        due: now,
        lastReview: now,
        reps: 1,
      ),
    );
    expect(plan().reviews, hasLength(1));
  });
}
