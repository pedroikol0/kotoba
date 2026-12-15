import 'dart:convert';
import 'dart:io';

import 'package:hive/hive.dart';
import 'package:kippu/features/settings/app_settings.dart';
import 'package:kippu/features/settings/progress_backup.dart';
import 'package:kippu/features/study/controllers/study_controller.dart';
import 'package:kippu/features/study/models/kanji.dart';
import 'package:kippu/features/study/modules/module_repository.dart';
import 'package:kippu/features/study/repositories/kanji_repository.dart';
import 'package:kippu/features/study/repositories/srs_repository.dart';
import 'package:kippu_srs/kippu_srs.dart';
import 'package:test/test.dart';

class _Kanji extends KanjiRepository {
  @override
  Future<List<Kanji>> loadJLPT(String level) async => [
    for (final k in level == 'N5' ? const ['a', 'b'] : const <String>[])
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

final _modules = jsonEncode({
  'passMark': 5,
  'modules': [
    {
      'id': 'm1',
      'name': 'm1',
      'blurb': '',
      'kanji': ['a', 'b'],
      'stories': <Object>[],
    },
  ],
});

void main() {
  late Directory dir;
  late Box meta, cards, log;
  late SrsRepository srs;
  late StudyController controller;
  final now = DateTime(2026, 5, 10, 9);

  setUp(() async {
    dir = Directory.systemTemp.createTempSync('kippu_log');
    Hive.init(dir.path);
    meta = await Hive.openBox('meta');
    cards = await Hive.openBox('cards');
    log = await Hive.openBox('log');
    srs = SrsRepository(cards: cards, meta: meta, log: log);
    controller = StudyController(
      _Kanji(),
      srs,
      modules: ModuleRepository(loadAsset: (_) async => _modules, meta: meta),
      settings: AppSettings(meta),
      newPerDay: 10,
      clock: () => now,
    );
    await controller.start();
  });
  tearDown(() async {
    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  test('every answer is written to the history', () {
    controller.rate(Rating.good);
    controller.rate(Rating.again);

    expect(srs.reviewCount, 2);
    final first = log.get(0) as List;
    expect(first[0], now.millisecondsSinceEpoch);
    expect(first[1], 'a');
    expect(first[2], 3, reason: 'good is 3');
    expect(first[3], CardPhase.newCard.index);
    expect(first[4], 0, reason: 'never reviewed before');
    expect(first[5], greaterThan(0), reason: 'it was scheduled ahead');
    expect((log.get(1) as List)[2], 1, reason: 'again is 1');
  });

  test('undoing an answer takes it out of the history', () {
    controller.rate(Rating.good);
    controller.rate(Rating.easy);
    controller.undo();

    expect(srs.reviewCount, 1);
    expect((log.get(0) as List)[2], 3);
    controller.undo();
    expect(srs.reviewCount, 0);
  });

  test('an answer for a card that already left writes nothing', () {
    final shown = controller.current!.kanji;
    controller.rate(Rating.good, kanji: shown);
    controller.rate(Rating.good, kanji: shown);

    expect(srs.reviewCount, 1);
  });

  test('the history goes into a backup and comes back from it', () async {
    controller.rate(Rating.good);
    controller.rate(Rating.hard);
    final text = ProgressBackup(cards: cards, meta: meta, log: log).export();
    expect(jsonDecode(text)['log'], hasLength(2));

    await log.clear();
    expect(srs.reviewCount, 0);
    final n = await ProgressBackup(
      cards: cards,
      meta: meta,
      log: log,
    ).import(text);
    expect(n, 2);
    expect(srs.reviewCount, 2);
    expect((log.get(1) as List)[2], 2, reason: 'hard is 2');
  });

  test('a backup from before the history keeps the current one', () async {
    controller.rate(Rating.good);
    final old = jsonDecode(
      ProgressBackup(cards: cards, meta: meta, log: log).export(),
    )..remove('log');

    await ProgressBackup(
      cards: cards,
      meta: meta,
      log: log,
    ).import(jsonEncode(old));
    expect(srs.reviewCount, 1);
  });

  test('a damaged history is refused', () {
    controller.rate(Rating.good);
    final data = jsonDecode(
      ProgressBackup(cards: cards, meta: meta, log: log).export(),
    );
    data['log'] = [
      ['x', 'a', 3, 0, 0, 5],
    ];
    expect(
      () => ProgressBackup.check(jsonEncode(data)),
      throwsA(isA<FormatException>()),
    );
  });

  test('erasing the progress empties the history too', () async {
    controller.rate(Rating.good);
    await ProgressBackup(cards: cards, meta: meta, log: log).erase();
    expect(srs.reviewCount, 0);
  });
}
