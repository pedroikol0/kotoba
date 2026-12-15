import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kippu_kana/kippu_kana.dart';
import 'package:kippu/features/kana/kana_game_page.dart';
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

  test('a lesson counts a kana right at the first try as learned', () async {
    final p = KanaProgress(box);
    final all = allKana([KanaScript.hiragana]);
    final (a, b) = (all[0], all[1]);
    await p.record(a.char, right: true, lesson: true);
    expect(p.knownAmong([a]), 1);
    // A kana missed in the lesson has to be earned again.
    await p.record(b.char, right: false, lesson: true);
    await p.record(b.char, right: true, lesson: true, firstTry: false);
    expect(p.knownAmong([b]), 0);
    expect(p.streak(b.char), 1);
  });

  test('only a faster time replaces the record', () async {
    final p = KanaProgress(box);
    final key = KanaProgress.bestKey(
      {KanaScript.katakana, KanaScript.hiragana},
      marked: true,
      typed: false,
    );
    expect(key, 'kana_best_hk_d_tap');
    expect(await p.submit(key, const Duration(seconds: 50)), isTrue);
    expect(await p.submit(key, const Duration(seconds: 60)), isFalse);
    expect(await p.submit(key, const Duration(seconds: 40)), isTrue);
    expect(p.best(key), const Duration(seconds: 40));
    expect(stopwatchLabel(const Duration(milliseconds: 67350)), '1:07.3');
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
