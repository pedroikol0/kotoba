// The study screen: taps and keys.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kippu/features/study/pages/study_page.dart';
import 'package:kippu/features/study/widgets/flashcard.dart';
import 'package:kippu/features/study/repositories/kanji_repository.dart';
import 'package:kippu/l10n/gen/app_localizations.dart';
import 'package:kippu/l10n/locale_controller.dart';

const _app = _StudyApp.new;

class _StudyApp extends StatelessWidget {
  const _StudyApp();

  @override
  Widget build(BuildContext context) => const MaterialApp(
    localizationsDelegates: [
      AppLocalizations.delegate,
      GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
    ],
    home: StudyPage(level: 'N5'),
  );
}

/// Lets real asynchronous work (asset loading) finish.
Future<void> Function() _settler(WidgetTester tester) => () async {
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 20)),
    );
    await tester.pump(const Duration(milliseconds: 400));
  }
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;

  setUpAll(() async {
    dir = await Directory.systemTemp.createTemp('study_page');
    Hive.init(dir.path);
    // In memory: a file write would never finish inside a widget test.
    await Hive.openBox('srs_cards', bytes: Uint8List(0));
    await Hive.openBox('srs_meta', bytes: Uint8List(0));
    await KanjiRepository().loadJLPT('N5');
  });

  // A file cached by one test never arrives in the next one's fake clock.
  setUp(rootBundle.clear);

  tearDownAll(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });

  testWidgets('the keyboard turns, answers, skips and undoes', (tester) async {
    await Hive.box('srs_cards').clear();
    await Hive.box('srs_meta').clear();
    final settle = _settler(tester);
    await tester.pumpWidget(_app());
    await settle();

    Future<void> press(LogicalKeyboardKey key) async {
      await tester.sendKeyEvent(key);
      await settle();
    }

    int rated() => Hive.box('srs_cards').length;

    // A number does nothing until the answer is showing.
    await press(LogicalKeyboardKey.digit3);
    expect(rated(), 0);

    await press(LogicalKeyboardKey.space);
    expect(find.text(tr.ratingGood.toUpperCase()), findsOneWidget);
    await press(LogicalKeyboardKey.digit3);
    expect(rated(), 1);

    await press(LogicalKeyboardKey.keyZ);
    expect(rated(), 0);

    await press(LogicalKeyboardKey.keyS);
    expect(rated(), 0);
    await press(LogicalKeyboardKey.enter);
    await press(LogicalKeyboardKey.digit4);
    expect(rated(), 1);
  });

  testWidgets('a double tap on an answer rates one card', (tester) async {
    await Hive.box('srs_cards').clear();
    await Hive.box('srs_meta').clear();
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final settle = _settler(tester);
    await tester.pumpWidget(_app());
    await settle();

    // Turn the card over.
    await tester.tapAt(tester.getCenter(find.byType(Scaffold).last));
    await settle();

    final good = find.text(tr.ratingGood.toUpperCase());
    final at = tester.getCenter(good);
    await tester.tapAt(at);
    await tester.pump(const Duration(milliseconds: 80));
    await tester.tapAt(at);
    await settle();

    expect(Hive.box('srs_cards').length, 1);
  });

  testWidgets('the answered card can be thrown aside', (tester) async {
    await Hive.box('srs_cards').clear();
    await Hive.box('srs_meta').clear();
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final settle = _settler(tester);
    await tester.pumpWidget(_app());
    await settle();
    int rated() => Hive.box('srs_cards').length;
    final middle = tester.getCenter(find.byType(Scaffold).last);

    // On the front a swipe turns the card, it answers nothing.
    await tester.fling(find.byType(Flashcard), const Offset(-200, 0), 900);
    await settle();
    expect(rated(), 0);
    expect(find.text(tr.ratingGood.toUpperCase()), findsOneWidget);

    // Pulled a little and let go, the card goes back.
    await tester.dragFrom(middle, const Offset(60, 0));
    await settle();
    expect(rated(), 0);

    await tester.dragFrom(middle, const Offset(200, 0));
    await settle();
    expect(rated(), 1);
  });
}
