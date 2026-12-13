import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:mobile/features/notebook/glossary.dart';
import 'package:mobile/features/notebook/notebook_repository.dart';
import 'package:mobile/features/study/modules/module_repository.dart';
import 'package:mobile/features/study/modules/study_module.dart';
import 'package:mobile/features/study/pages/module_quiz_page.dart';
import 'package:mobile/l10n/gen/app_localizations.dart';
import 'package:mobile/l10n/locale_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<StudyModule> modules;
  late ModuleRepository repo;

  setUpAll(() async {
    Hive.init(Directory.systemTemp.createTempSync('kotoba_notebook').path);
    await Hive.openBox('srs_cards');
    await Hive.openBox('srs_meta');
    repo = ModuleRepository(loadAsset: (p) => File(p).readAsString());
    modules = await repo.load();
    await Glossary.load();
  });

  tearDownAll(Hive.close);

  test('every word of every story has a meaning in all six languages', () {
    for (final module in modules) {
      for (final story in module.stories) {
        for (final s in story.segments) {
          if (s.blank case final b?) {
            expect(Glossary.of(b.word, b.reading), isNotNull, reason: b.word);
            continue;
          }
          expect(s.words.join(), s.text);
          for (final w in s.words) {
            if (w == '。' || w == '、') continue;
            final entry = Glossary.of(w);
            expect(entry, isNotNull, reason: w);
            expect(entry!.meanings.keys, hasLength(6), reason: w);
          }
        }
      }
    }
  });

  test('saved words stay, newest first, until removed', () async {
    final notebook = NotebookRepository();
    const a = SavedWord(word: '山', reading: 'やま', meaning: 'mountain');
    const b = SavedWord(word: '川', reading: 'かわ', meaning: 'river');
    await notebook.save(a, now: DateTime(2026, 1, 1));
    await notebook.save(b, now: DateTime(2026, 1, 2));
    expect([for (final w in notebook.words()) w.word], ['川', '山']);
    expect(notebook.contains('山', 'やま'), isTrue);

    KLocale.instance.resolved = const Locale('pt');
    expect(notebook.words().last.localMeaning, 'montanha');
    KLocale.instance.resolved = const Locale('en');

    // The backup is JSON, so what is stored must be too.
    jsonEncode(Hive.box('srs_meta').get('notebook'));
    await notebook.remove('山', 'やま');
    await notebook.remove('川', 'かわ');
    expect(notebook.words(), isEmpty);
  });

  testWidgets('a story word opens its meaning and can be saved', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(500, 1400);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: ModuleQuizPage(modules: modules, index: 0, repo: repo),
      ),
    );
    await tester.pumpAndSettle();

    // The first story starts with きょう は.
    await tester.tapOnText(find.textRange.ofSubstring('きょう'));
    await tester.pumpAndSettle();
    expect(find.text('today'), findsOneWidget);
    await tester.runAsync(() async {
      await tester.tap(find.text('SAVE TO NOTEBOOK'));
      await Future<void>.delayed(const Duration(milliseconds: 100));
    });
    await tester.pumpAndSettle();
    expect(find.text('SAVED — REMOVE'), findsOneWidget);
    expect(NotebookRepository().contains('きょう', 'きょう'), isTrue);
  });
}
