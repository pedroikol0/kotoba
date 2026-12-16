import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kippu_kana/kippu_kana.dart';
import 'package:kippu/features/kana/kana_game_page.dart';
import 'package:kippu/features/settings/app_settings.dart';
import 'package:kippu/features/kana/kana_learn_page.dart';
import 'package:kippu/features/kana/kana_progress.dart';
import 'package:kippu/features/kana/kana_widgets.dart';

void main() {
  late Directory dir;
  late Box box;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('kana');
    Hive.init(dir.path);
    box = await Hive.openBox('srs_meta');
  });

  tearDown(() async {
    AppSettings.forget();
    await Hive.close();
    await dir.delete(recursive: true);
  });

  test('three right answers make a kana known, one miss starts over', () async {
    final p = KanaProgress(box);
    final a = allKana([KanaScript.hiragana]).first;
    for (var i = 0; i < 4; i++) {
      await p.record(a.char, right: true);
    }
    expect(p.streak(a.char), KanaProgress.mastered);
    expect(p.knownAmong([a]), 1);
    await p.record(a.char, right: false);
    expect(p.knownAmong([a]), 0);
  });

  test(
    'a lesson counts a clean answer double: two rounds make it known',
    () async {
      final p = KanaProgress(box);
      final all = allKana([KanaScript.hiragana]);
      final (a, b) = (all[0], all[1]);
      await p.record(a.char, right: true, lesson: true);
      expect(p.knownAmong([a]), 0);
      expect(p.streak(a.char), 2);
      await p.record(a.char, right: true, lesson: true);
      expect(p.knownAmong([a]), 1);
      // A kana missed in the lesson has to be earned again.
      await p.record(b.char, right: false, lesson: true);
      await p.record(b.char, right: true, lesson: true, firstTry: false);
      expect(p.knownAmong([b]), 0);
      expect(p.streak(b.char), 1);
    },
  );

  testWidgets('the lesson page opens a line in place and practises it', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final row = kanaRows(KanaScript.hiragana, marked: true).first;
    await tester.pumpWidget(const MaterialApp(home: KanaLearnPage()));
    await tester.pump();
    // The first line is open: its kana are on the page.
    for (final g in row.gana) {
      expect(find.text(g.char), findsWidgets);
    }
    // The big kana of the question, not the small ones of the cards.
    final asked = find.byWidgetPredicate(
      (w) => w is Text && w.style?.fontSize == 90,
    );
    Future<void> round(Finder begin) async {
      await tester.ensureVisible(begin);
      await tester.tap(begin);
      await tester.pumpAndSettle();
      for (var i = 0; i < row.gana.length; i++) {
        final shown = row.gana.firstWhere(
          (g) => (tester.widget<Text>(asked).data) == g.char,
        );
        final choice = find.widgetWithText(KanaButton, shown.romaji);
        await tester.ensureVisible(choice);
        await tester.runAsync(() async {
          await tester.tap(choice);
          await Future<void>.delayed(const Duration(milliseconds: 20));
        });
        await tester.pumpAndSettle();
      }
    }

    await round(find.widgetWithText(KanaButton, 'PRACTISE'));
    expect(find.text('No mistakes'), findsOneWidget);
    // One clean round is not enough: it asks for another.
    expect(find.widgetWithText(KanaButton, 'NEXT LINE'), findsNothing);
    await round(find.widgetWithText(KanaButton, 'PLAY AGAIN'));
    expect(KanaProgress(box).knownAmong(row.gana), row.gana.length);
    expect(find.widgetWithText(KanaButton, 'NEXT LINE'), findsOneWidget);
    await tester.runAsync(() => Hive.close());
  });

  testWidgets('a row drill can be played to the end', (tester) async {
    final row = kanaRows(KanaScript.hiragana).first;
    await tester.pumpWidget(MaterialApp(home: KanaGamePage(drill: row)));
    for (var i = 1; i < row.gana.length; i++) {
      await tester.ensureVisible(find.widgetWithText(KanaButton, 'NEXT'));
      await tester.tap(find.widgetWithText(KanaButton, 'NEXT'));
      await tester.pump();
    }
    await tester.ensureVisible(find.widgetWithText(KanaButton, 'PRACTISE'));
    await tester.tap(find.widgetWithText(KanaButton, 'PRACTISE'));
    await tester.pump();

    for (var i = 0; i < row.gana.length; i++) {
      final shown = row.gana.firstWhere(
        (g) => find.text(g.char).evaluate().isNotEmpty,
      );
      final choice = find.widgetWithText(KanaButton, shown.romaji);
      await tester.ensureVisible(choice);
      await tester.runAsync(() async {
        await tester.tap(choice);
        await Future<void>.delayed(const Duration(milliseconds: 20));
      });
      await tester.pump();
    }

    expect(find.text('No mistakes'), findsOneWidget);
    await tester.runAsync(() => Hive.close());
  });
}
