// Renders every screen on a range of phone and tablet sizes, in every language
// and with larger text, and fails on any overflow or layout error.
import 'package:kippu/features/guide/guide_page.dart';
import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kippu_kana/kippu_kana.dart';
import 'package:kippu/features/celebrate/celebration_page.dart';
import 'package:kippu/features/celebrate/moment.dart';
import 'package:kippu/features/notebook/content_text.dart';
import 'package:kippu/features/notebook/glossary.dart';
import 'package:kippu/features/notebook/notebook_page.dart';
import 'package:kippu/features/kana/kana_help.dart';
import 'package:kippu/features/study/widgets/review_break.dart';
import 'package:kippu/features/tutorial/tutorial_page.dart';
import 'package:kippu/features/notebook/notebook_repository.dart';
import 'package:kippu/brand/brand_page.dart';
import 'package:kippu/features/share/certificate_page.dart';
import 'package:kippu/features/kana/kana_game_page.dart';
import 'package:kippu/features/kana/kana_learn_page.dart';
import 'package:kippu/features/kana/kana_page.dart';
import 'package:kippu/features/kana/kana_widgets.dart';
import 'package:kippu/features/settings/app_settings.dart';
import 'package:kippu/features/settings/progress_backup.dart';
import 'package:kippu/features/settings/settings_page.dart';
import 'package:kippu/features/study/exam/exam.dart';
import 'package:kippu/features/study/exam/exam_page.dart';
import 'package:kippu/features/study/modules/module_repository.dart';
import 'package:kippu/features/study/widgets/ticket.dart';
import 'package:kippu/features/study/pages/credits_page.dart';
import 'package:kippu/features/study/pages/kanji_detail_page.dart';
import 'package:kippu/features/study/pages/level_selection_page.dart';
import 'package:kippu/features/study/pages/module_quiz_page.dart';
import 'package:kippu/features/study/pages/modules_page.dart';
import 'package:kippu/features/study/pages/study_page.dart';
import 'package:kippu/features/study/practice/practice_page.dart';
import 'package:kippu/features/study/repositories/kanji_index.dart';
import 'package:kippu/features/study/repositories/kanji_repository.dart';
import 'package:kippu/l10n/gen/app_localizations.dart';
import 'package:kippu/l10n/locale_controller.dart';
import 'package:kippu/theme/app_theme.dart';

const sizes = [
  Size(320, 568), // smallest phones
  Size(360, 640),
  Size(375, 667),
  Size(390, 844),
  Size(412, 915),
  Size(430, 932),
  Size(844, 390), // phone on its side
  Size(768, 1024), // tablet
  Size(1280, 800),
];
const textScales = [1.0, 1.3, AppSettings.maxTextScale];

Future<void> _loadFonts() async {
  for (final (family, files) in [
    ('KanaDigital', ['MPlus1Code-Kana']),
    ('ShipporiMincho', ['ShipporiMincho-Regular', 'ShipporiMincho-Bold']),
    ('PlexMono', ['IBMPlexMono-Regular', 'IBMPlexMono-Bold']),
  ]) {
    final loader = FontLoader(family);
    for (final f in files) {
      loader.addFont(
        File(
          'assets/fonts/$f.ttf',
        ).readAsBytes().then((b) => ByteData.view(b.buffer)),
      );
    }
    await loader.load();
  }
}

/// Lets real asynchronous work (asset loading) finish.
Future<void> _settle(WidgetTester tester) async {
  for (var i = 0; i < 3; i++) {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 15)),
    );
    await tester.pump(const Duration(milliseconds: 400));
  }
}

/// Walks down every vertical list so that lazy children get laid out too.
Future<void> _scrollThrough(WidgetTester tester) async {
  for (final state in tester.stateList<ScrollableState>(
    find.byType(Scrollable),
  )) {
    final pos = state.position;
    if (pos.axis != Axis.vertical) continue;
    for (var i = 0; i < 40 && pos.pixels < pos.maxScrollExtent; i++) {
      pos.jumpTo(
        (pos.pixels + pos.viewportDimension * 0.8).clamp(
          0,
          pos.maxScrollExtent,
        ),
      );
      await tester.pump();
    }
  }
}

Future<void> _press(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pump();
  await tester.tap(finder);
  await tester.pump(const Duration(milliseconds: 400));
}

/// [_press] for something a lazy list may not have built yet.
Future<void> _reach(WidgetTester tester, Finder finder) async {
  if (finder.evaluate().isEmpty) {
    await tester.scrollUntilVisible(
      finder,
      120,
      scrollable: find.byType(Scrollable).last,
    );
  }
  await _press(tester, finder);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;
  late Map<String, Future<void> Function(WidgetTester)> extra;
  final pages = <String, Widget Function()>{};

  setUpAll(() async {
    await _loadFonts();
    dir = await Directory.systemTemp.createTemp('layout');
    Hive.init(dir.path);
    await Hive.openBox('srs_cards');
    await Hive.openBox('srs_meta');

    final repo = KanjiRepository();
    for (final level in ['N5', 'N4', 'N3', 'N2', 'N1']) {
      await repo.loadJLPT(level);
    }
    await KanjiIndex.instance.load();
    await Glossary.load();
    await ContentText.load();
    final moduleRepo = ModuleRepository(loadAsset: rootBundle.loadString);
    final modules = await moduleRepo.load();
    final kanji = (await repo.loadJLPT('N5')).first;
    final row = kanaRows(KanaScript.hiragana).first;

    pages.addAll({
      'home': () => const LevelSelectionPage(),
      'settings': () => const SettingsPage(),
      'dojo': () => const KanaPage(),
      'dojo+table': () => const KanaPage(),
      'learn': () => const KanaLearnPage(),
      'lesson': () => KanaGamePage(drill: row, next: [row]),
      'practice': () => KanaGamePage(drill: row, next: [row]),
      'results': () => KanaGamePage(drill: row, next: [row]),
      'attack setup': () => const KanaGamePage(),
      'attack play': () => const KanaGamePage(),
      'card front': () => const StudyPage(level: 'N5'),
      'card back': () => const StudyPage(level: 'N5'),
      // N4 is locked at first, so this shows the end-of-session screen.
      'session end': () => const StudyPage(level: 'N4'),
      'detail': () => KanjiDetailPage(kanji: kanji),
      'modules': () => const ModulesPage(),
      'level without modules': () => const ModulesPage(level: 'N4'),
      'quiz': () =>
          ModuleQuizPage(modules: modules, index: 0, repo: moduleRepo),
      'exam intro': () =>
          ExamPage(level: 'N5', modules: modules, repo: moduleRepo),
      'exam question': () => ExamPage(
        level: 'N5',
        modules: modules,
        repo: moduleRepo,
        random: Random(1),
      ),
      'exam passage': () => ExamPage(
        level: 'N5',
        modules: modules,
        repo: moduleRepo,
        random: Random(1),
      ),
      'skip sheet': () => const LevelSelectionPage(),
      'credits': () => const CreditsPage(),
      'brand': () => const BrandPage(),
      'certificate': () => CertificatePage(
        level: 'N5',
        score: 32,
        total: 35,
        date: DateTime(2026, 12, 13),
      ),
      for (final look in Celebration.values)
        'celebration ${look.name}': () =>
            CelebrationPage(moment: Moment.review(128), look: look),
      'kanji practice': () => PracticePage(kanji: [kanji]),
      'review break': () =>
          const ReviewBreakPage(right: 18, wrong: 12, fresh: 5),
      'tutorial': () => const TutorialPage(),
      'guide': () => const GuidePage(topic: 'sokuon'),
      'guide advanced': () => const GuidePage(topic: 'keigo'),
      'kana help': () => const KanaPage(),
      'notebook': () => const NotebookPage(),
      'word sheet': () =>
          ModuleQuizPage(modules: modules, index: 0, repo: moduleRepo),
    });

    // So that the settings page also shows the row that undoes a restore.
    await Hive.box('srs_meta').put(ProgressBackup.beforeKey, '{}');
    await Hive.box('srs_meta').put('certificate_name', 'Maria Aparecida');

    // A long entry, to see the list and its sheet at their widest.
    await NotebookRepository().save(
      const SavedWord(
        word: '十一時半',
        reading: 'じゅういちじはん',
        meaning: 'half past eleven',
        source: 'Time',
      ),
    );

    extra = {
      'tutorial': (t) async {
        for (var i = 0; i < 6; i++) {
          await _scrollThrough(t);
          if (i == 2) {
            // The question moves on by itself once answered. The answer is
            // written to disk, so it needs real time to finish.
            final answer = find.text(tr.askKanaYes);
            await t.ensureVisible(answer);
            await t.pump();
            await t.runAsync(() async {
              await t.tap(answer);
              await Future<void>.delayed(const Duration(milliseconds: 450));
            });
            await t.pump();
          } else {
            await _press(t, find.text(tr.tutNext.toUpperCase()));
          }
          await t.pump(const Duration(milliseconds: 500));
        }
      },
      'kana help': (t) async {
        await _press(t, find.text(tr.kanaHelpTitle));
        expect(find.byType(KanaHelp), findsOneWidget);
      },
      'skip sheet': (t) async {
        await _reach(t, find.text('N2'));
      },
      'exam question': (t) async {
        await _reach(t, find.byType(StubButton));
      },
      // On to the last part, where a text stands above the question.
      'exam passage': (t) async {
        await _reach(t, find.byType(StubButton));
        final before =
            ExamSection.reading.size +
            ExamSection.writing.size +
            ExamSection.context.size;
        for (var i = 0; i < before; i++) {
          await _reach(t, find.byKey(const ValueKey('option-0')));
          await _reach(t, find.byType(StubButton));
        }
      },
      'word sheet': (t) async {
        await t.tapOnText(find.textRange.ofSubstring('きょう'));
        await t.pump();
        await t.pump(const Duration(seconds: 1));
      },
      'dojo+table': (t) async {
        // Below the fold on short screens, where the list has not built it.
        await t.scrollUntilVisible(
          find.byType(KanaButton),
          120,
          scrollable: find.byType(Scrollable).first,
        );
        await _press(t, find.byType(KanaButton).first);
      },
      'practice': (t) async {
        for (var i = 0; i < row.gana.length; i++) {
          await _press(t, find.byType(KanaButton).first);
        }
      },
      'results': (t) async {
        for (var i = 0; i < row.gana.length; i++) {
          await _press(t, find.byType(KanaButton).first);
        }
        for (var i = 0; i < row.gana.length; i++) {
          final shown = row.gana.firstWhere(
            (g) => find.text(g.char).evaluate().isNotEmpty,
          );
          final choice = find.widgetWithText(KanaButton, shown.romaji);
          await t.ensureVisible(choice);
          await t.runAsync(() async {
            await t.tap(choice);
            await Future<void>.delayed(const Duration(milliseconds: 5));
          });
          await t.pump();
        }
      },
      'attack play': (t) async {
        // The last button on the setup screen starts the round.
        await _press(t, find.byType(KanaButton).last);
        for (var i = 0; i < 4; i++) {
          await t.pump(const Duration(milliseconds: 700));
        }
      },
      'card back': (t) async {
        await t.tapAt(t.getCenter(find.byType(Scaffold).last));
        await t.pump();
        await t.pump(const Duration(seconds: 1));
      },
    };
  });

  tearDownAll(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });

  for (final (lang, _) in appLanguages) {
    testWidgets('no layout errors in $lang', (tester) async {
      // A file cached in one test never arrives in the next one's clock.
      rootBundle.clear();
      final problems = <String>{};
      var where = '';
      final old = FlutterError.onError;
      FlutterError.onError = (d) {
        // The line naming the widget that broke, when Flutter knows it.
        final at = RegExp(r'lib/[\w/]+\.dart:\d+').firstMatch(d.toString());
        problems.add(
          '$where: ${d.exceptionAsString().split('\n').first} ${at?[0] ?? ''}',
        );
      };
      KLocale.instance.choice = lang;
      KLocale.instance.resolved = Locale(lang);
      addTearDown(tester.view.reset);

      try {
        for (final size in sizes) {
          for (final scale in textScales) {
            for (final entry in pages.entries) {
              where =
                  '${entry.key} ${size.width.toInt()}x${size.height.toInt()} '
                  'x$scale';
              tester.view.devicePixelRatio = 1;
              tester.view.physicalSize = size;
              await tester.pumpWidget(const SizedBox());
              await tester.pumpWidget(
                MaterialApp(
                  theme: AppTheme.build(kt),
                  locale: Locale(lang),
                  supportedLocales: AppLocalizations.supportedLocales,
                  localizationsDelegates: const [
                    AppLocalizations.delegate,
                    GlobalMaterialLocalizations.delegate,
                    GlobalWidgetsLocalizations.delegate,
                    GlobalCupertinoLocalizations.delegate,
                  ],
                  builder: (context, child) => MediaQuery(
                    data: MediaQuery.of(
                      context,
                    ).copyWith(textScaler: TextScaler.linear(scale)),
                    child: KBackground(child: child!),
                  ),
                  home: entry.value(),
                ),
              );
              await _settle(tester);
              await extra[entry.key]?.call(tester);
              await _scrollThrough(tester);
            }
          }
        }
        await tester.pumpWidget(const SizedBox());
      } finally {
        FlutterError.onError = old;
      }
      expect(problems, isEmpty, reason: problems.join('\n'));
    }, timeout: const Timeout(Duration(minutes: 8)));
  }
}
