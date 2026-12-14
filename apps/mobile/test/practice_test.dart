import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kippu/features/study/practice/practice_page.dart';
import 'package:kippu/features/study/practice/practice_session.dart';
import 'package:kippu/features/study/repositories/kanji_repository.dart';
import 'package:kippu/l10n/locale_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Hive.openBox('srs_cards', bytes: Uint8List(0));
    await Hive.openBox('srs_meta', bytes: Uint8List(0));
    KLocale.instance.resolved = const Locale('en');
    await KanjiRepository().loadJLPT('N5');
  });

  setUp(rootBundle.clear);

  test('a missed kanji comes back until it is known', () async {
    final kanji = (await KanjiRepository().loadJLPT('N5')).take(5).toList();
    final session = PracticeSession(kanji, random: Random(1));
    final first = session.current!;
    session.answer(knew: false);
    expect(session.current, isNot(first));
    expect(session.remaining, 5);
    while (!session.isDone) {
      session.answer(knew: true);
    }
    expect(session.missed, [first]);
    expect(session.turns, 6);
  });

  testWidgets('practises to the end and leaves the schedule alone', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final kanji = (await tester.runAsync(
      () => KanjiRepository().loadJLPT('N5'),
    ))!.take(3).toList();

    await tester.pumpWidget(MaterialApp(home: PracticePage(kanji: kanji)));
    await tester.pumpAndSettle();
    for (var i = 0; i < 3; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      await tester.sendKeyEvent(LogicalKeyboardKey.digit3);
      await tester.pumpAndSettle();
    }
    expect(
      find.text('REVIEW ONLY: YOUR SCHEDULE DOES NOT CHANGE.'),
      findsNothing,
    );
    expect(Hive.box('srs_cards').isEmpty, isTrue);
    expect(find.text('BACK'), findsOneWidget);
  });
}
