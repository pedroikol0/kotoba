import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:hive/hive.dart';
import 'package:kippu_srs/kippu_srs.dart';
import 'package:kippu/features/settings/app_settings.dart';
import 'package:kippu/features/settings/progress_backup.dart';
import 'package:kippu/features/study/repositories/srs_repository.dart';
import 'package:kippu/theme/app_theme.dart';
import 'package:test/test.dart';

void main() {
  late Directory dir;
  late Box meta, cards;

  setUp(() async {
    dir = Directory.systemTemp.createTempSync('kippu_settings');
    Hive.init(dir.path);
    final id = DateTime.now().microsecondsSinceEpoch;
    meta = await Hive.openBox('meta$id');
    cards = await Hive.openBox('cards$id');
  });
  tearDown(() async {
    await Hive.close();
    dir.deleteSync(recursive: true);
  });

  group('AppSettings', () {
    test(
      'a write the browser never finishes does not hold the app back',
      () async {
        final s = AppSettings(_StuckBox());
        expect(s.tutorialSeen, isFalse);
        final saved = s.setTutorialSeen();
        // The value is in use at once, before the write ends.
        expect(s.tutorialSeen, isTrue);
        await saved;
        expect(s.tutorialSeen, isTrue);
      },
    );

    test('a fresh install uses the defaults', () {
      final s = AppSettings(meta);
      expect(s.newPerDay, 5);
      expect(s.maxReviews, 20);
      expect(s.order, SessionOrder.dueFirst);
      expect(s.retention, 0.90);
      expect(s.learningStep, 10);
      expect(s.autoPlay, isFalse);
      expect(s.showIntervals, isTrue);
      expect(s.showHints, isTrue);
      expect(s.haptics, isTrue);
      expect(s.reduceMotion, isFalse);
    });

    test('kana use the digital face unless the brush one is chosen', () async {
      expect(AppSettings(meta).kanaFont, 'digital');
      await AppSettings(meta).setKanaFont('mincho');
      expect(AppSettings(meta).kanaFont, 'mincho');
    });

    test('values are kept and listeners are told', () async {
      final s = AppSettings(meta);
      var calls = 0;
      s.addListener(() => calls++);
      await s.setNewPerDay(20);
      await s.setOrder(SessionOrder.mixed);
      await s.setAutoPlay(true);
      expect(calls, 3);
      // A new object over the same box sees them: they survive a restart.
      final again = AppSettings(meta);
      expect(again.newPerDay, 20);
      expect(again.order, SessionOrder.mixed);
      expect(again.autoPlay, isTrue);
    });

    test('a value of the wrong type falls back to the default', () async {
      await meta.put('s.newPerDay', 'many');
      await meta.put('s.order', 'sideways');
      final s = AppSettings(meta);
      expect(s.newPerDay, 5);
      expect(s.order, SessionOrder.dueFirst);
    });

    test('reset restores defaults and leaves progress alone', () async {
      await meta.put('study_days', ['2026-01-01']);
      final s = AppSettings(meta);
      await s.setNewPerDay(50);
      await s.reset();
      expect(s.newPerDay, 5);
      expect(meta.get('study_days'), ['2026-01-01']);
    });
  });

  group('theme', () {
    test('defaults to paper and remembers the choice', () async {
      final s = AppSettings(meta);
      expect(s.themeName, 'paper');
      await s.setThemeName('dark');
      expect(AppSettings(meta).themeName, 'dark');
    });

    test('an unknown name falls back to paper', () {
      expect(themeNamed('neon').name, 'paper');
      expect(themeNamed('dark').dark, isTrue);
      expect(themeNamed('vintage').name, 'paper');
    });

    test('text stays readable on paper, cards and every level colour', () {
      double contrast(Color a, Color b) {
        final la = a.computeLuminance(), lb = b.computeLuminance();
        final hi = la > lb ? la : lb, lo = la > lb ? lb : la;
        return (hi + 0.05) / (lo + 0.05);
      }

      for (final t in allThemes) {
        for (final bg in [t.paper, t.card]) {
          expect(contrast(t.ink, bg), greaterThan(7), reason: '${t.name} ink');
        }
        for (final bg in [t.n5, t.n4, t.n3, t.n2, t.n1]) {
          expect(
            contrast(t.ink, bg),
            greaterThan(4.5),
            reason: '${t.name} level',
          );
        }
        expect(
          contrast(t.inkSoft, t.card),
          greaterThan(4.5),
          reason: '${t.name} soft ink',
        );
      }
    });
  });

  group('ProgressBackup', () {
    final card = const SrsCard.fresh().copyWith(
      phase: CardPhase.review,
      stability: 12.5,
      reps: 3,
    );

    test(
      'export then import on a clean device brings everything back',
      () async {
        final srs = SrsRepository(cards: cards, meta: meta);
        await srs.put('日', card);
        await srs.markStudied(DateTime(2026, 3, 1));
        await meta.put('modules', {
          'n5-1': {'passed': true},
        });
        final text = ProgressBackup(cards: cards, meta: meta).export();

        final id = DateTime.now().microsecondsSinceEpoch + 1;
        final cards2 = await Hive.openBox('c$id');
        final meta2 = await Hive.openBox('m$id');
        final n = await ProgressBackup(cards: cards2, meta: meta2).import(text);

        expect(n, 1);
        final back = SrsRepository(cards: cards2, meta: meta2);
        expect(back.get('日').stability, 12.5);
        expect(back.totalDays, 1);
        expect(meta2.get('modules'), {
          'n5-1': {'passed': true},
        });
      },
    );

    test('preferences and voice are not part of a backup', () async {
      await meta.put('s.newPerDay', 30);
      await meta.put('voice', 'Kyoko');
      await meta.put('study_days', ['2026-01-01']);
      final text = ProgressBackup(cards: cards, meta: meta).export();
      expect(text.contains('Kyoko'), isFalse);
      expect(text.contains('s.newPerDay'), isFalse);
      expect(text.contains('study_days'), isTrue);
    });

    test('import replaces progress but keeps preferences', () async {
      final srs = SrsRepository(cards: cards, meta: meta);
      await srs.put('月', card);
      await AppSettings(meta).setNewPerDay(30);
      final backup = ProgressBackup(cards: cards, meta: meta);
      final text = backup.export();

      await srs.put('火', card);
      await backup.import(text);

      expect(cards.containsKey('火'), isFalse);
      expect(cards.containsKey('月'), isTrue);
      expect(AppSettings(meta).newPerDay, 30);
    });

    test('text that is not a backup is refused and changes nothing', () async {
      await SrsRepository(cards: cards, meta: meta).put('日', card);
      final backup = ProgressBackup(cards: cards, meta: meta);
      for (final bad in ['', 'hello', '[1,2]', '{"kippu":2}', '{"kippu":1}']) {
        expect(() => backup.import(bad), throwsFormatException, reason: bad);
      }
      expect(cards.containsKey('日'), isTrue);
    });

    test('a damaged backup is refused and changes nothing', () async {
      await SrsRepository(cards: cards, meta: meta).put('日', card);
      final backup = ProgressBackup(cards: cards, meta: meta);
      String wrap({Object? aCard, Map<String, Object?>? someMeta}) =>
          jsonEncode({
            'kippu': 1,
            'cards': {'月': aCard ?? card.toJson()},
            'meta': someMeta ?? {},
          });

      for (final bad in [
        wrap(aCard: 'x'),
        wrap(aCard: {...card.toJson(), 'reps': 'x'}),
        wrap(aCard: {...card.toJson(), 'phase': 'sideways'}),
        wrap(someMeta: {'new_count': '3'}),
        wrap(someMeta: {'study_days': 'monday'}),
        wrap(
          someMeta: {
            'modules': {'n5-1': true},
          },
        ),
        wrap(
          someMeta: {
            'kana_mastery': {'あ': 'x'},
          },
        ),
        wrap(someMeta: {'kana_best_h_tap': 'fast'}),
      ]) {
        expect(() => backup.import(bad), throwsFormatException, reason: bad);
      }
      expect(cards.keys, ['日']);
      expect(backup.canUndoRestore, isFalse);
    });

    test('a restore can be undone', () async {
      final srs = SrsRepository(cards: cards, meta: meta);
      await srs.put('月', card);
      final backup = ProgressBackup(cards: cards, meta: meta);
      final old = backup.export();

      await srs.remove('月');
      await srs.put('火', card);
      await srs.markStudied(DateTime(2026, 3, 1));
      await backup.import(old);
      expect(cards.keys, ['月']);
      expect(srs.totalDays, 0);
      expect(backup.canUndoRestore, isTrue);
      expect(backup.export(), isNot(contains(ProgressBackup.beforeKey)));

      await backup.undoRestore();
      expect(cards.keys, ['火']);
      expect(srs.totalDays, 1);
      expect(backup.canUndoRestore, isFalse);
    });

    test('erase also drops the copy kept by a restore', () async {
      await SrsRepository(cards: cards, meta: meta).put('日', card);
      final backup = ProgressBackup(cards: cards, meta: meta);
      await backup.import(backup.export());
      await backup.erase();
      expect(backup.canUndoRestore, isFalse);
    });

    test('erase clears progress and keeps preferences', () async {
      await SrsRepository(cards: cards, meta: meta).put('日', card);
      await meta.put('study_days', ['2026-01-01']);
      await AppSettings(meta).setNewPerDay(30);
      await ProgressBackup(cards: cards, meta: meta).erase();
      expect(cards.isEmpty, isTrue);
      expect(meta.containsKey('study_days'), isFalse);
      expect(AppSettings(meta).newPerDay, 30);
    });
  });

  test('a backup made under the old name is still read', () {
    const old = '{"kotoba":1,"cards":{},"meta":{"new_count":3}}';
    expect(ProgressBackup.check(old)['meta'], {'new_count': 3});
  });
}

/// A box whose writes never finish, as the database of Safari on an iPhone
/// can behave.
class _StuckBox implements Box {
  @override
  dynamic get(dynamic key, {dynamic defaultValue}) => defaultValue;

  @override
  Future<void> put(dynamic key, dynamic value) => Completer<void>().future;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
