// The home screen promises only what a session will deliver.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kotoba_srs/kotoba_srs.dart';
import 'package:mobile/features/settings/app_settings.dart';
import 'package:mobile/features/study/modules/module_repository.dart';
import 'package:mobile/features/study/modules/study_module.dart';
import 'package:mobile/features/study/pages/level_selection_page.dart';
import 'package:mobile/features/study/pages/module_quiz_page.dart';
import 'package:mobile/features/study/repositories/kanji_repository.dart';
import 'package:mobile/features/study/repositories/srs_repository.dart';
import 'package:mobile/features/study/speakable.dart';
import 'package:mobile/l10n/gen/app_localizations.dart';
import 'package:mobile/l10n/locale_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;
  late List<StudyModule> modules;

  setUpAll(() async {
    dir = await Directory.systemTemp.createTemp('home');
    Hive.init(dir.path);
    // In memory: a file write would never finish inside a widget test.
    await Hive.openBox('srs_cards', bytes: Uint8List(0));
    await Hive.openBox('srs_meta', bytes: Uint8List(0));
    for (final level in ['N5', 'N4', 'N3', 'N2', 'N1']) {
      await KanjiRepository().loadJLPT(level);
    }
    modules = await ModuleRepository(loadAsset: rootBundle.loadString).load();
  });

  setUp(rootBundle.clear);

  tearDownAll(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });

  testWidgets('a learned module sends you to its quiz, not to an empty '
      'session', (tester) async {
    tester.view.physicalSize = const Size(400, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await Hive.box('srs_cards').clear();
    await Hive.box('srs_meta').clear();
    final later = SrsCard(
      phase: CardPhase.review,
      stability: 30,
      difficulty: 5,
      due: DateTime.now().add(const Duration(days: 30)),
      reps: 1,
    );
    for (final k in modules.first.kanji) {
      await SrsRepository().put(k, later);
    }

    Future<void> settle() async {
      for (var i = 0; i < 4; i++) {
        await tester.runAsync(
          () => Future<void>.delayed(const Duration(milliseconds: 20)),
        );
        await tester.pump(const Duration(milliseconds: 400));
      }
    }

    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: LevelSelectionPage(),
      ),
    );
    await settle();

    expect(find.text('+ 0'), findsOneWidget);
    expect(find.text(tr.startSession.toUpperCase()), findsNothing);
    // N4 to N1 say why they are closed.
    expect(find.text(tr.finishN5First.toUpperCase()), findsNWidgets(4));

    await tester.tap(find.text(tr.takeQuiz(modules.first.name).toUpperCase()));
    await settle();
    expect(find.byType(ModuleQuizPage), findsOneWidget);
  });

  test('the text size follows the device and stops at what is tested', () {
    expect(AppSettings.effectiveTextScale(1, 1), 1);
    expect(AppSettings.effectiveTextScale(1.3, 1), 1.3);
    expect(AppSettings.effectiveTextScale(2, 1.3), AppSettings.maxTextScale);
  });

  test('a voice is not given the dictionary marks', () {
    expect(speakable('にち / ひ'), 'にち、ひ');
    expect(speakable('ひと.つ'), 'ひとつ');
    expect(speakable('-び'), 'び');
    expect(speakable('こんにちは。'), 'こんにちは。');
    expect(speakable(' / '), '');
  });
}
