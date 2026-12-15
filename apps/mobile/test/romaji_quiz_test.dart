import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kippu/features/notebook/content_text.dart';
import 'package:kippu/features/notebook/glossary.dart';
import 'package:kippu/features/notebook/story_text.dart';
import 'package:kippu/features/settings/app_settings.dart';
import 'package:kippu/features/study/modules/module_repository.dart';
import 'package:kippu/features/study/modules/study_module.dart';
import 'package:kippu/features/study/pages/module_quiz_page.dart';
import 'package:kippu/l10n/gen/app_localizations.dart';
import 'package:kippu/l10n/locale_controller.dart';

/// The quiz with romaji under every line, on the narrowest phone with the
/// largest text, from the first blank to the result.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late List<StudyModule> modules;
  late ModuleRepository repo;

  setUpAll(() async {
    await Hive.openBox('srs_cards', bytes: Uint8List(0));
    final meta = await Hive.openBox('srs_meta', bytes: Uint8List(0));
    await AppSettings.instance.setRomaji(true);
    await Glossary.load();
    await ContentText.load();
    repo = ModuleRepository(loadAsset: rootBundle.loadString, meta: meta);
    modules = await repo.load();
  });

  tearDownAll(Hive.close);

  testWidgets('every story fits and keeps its romaji to the end', (t) async {
    t.view.devicePixelRatio = 1;
    t.view.physicalSize = const Size(320, 640);
    addTearDown(t.view.reset);
    final tr = lookupAppLocalizations(const Locale('en'));
    KLocale.instance.resolved = const Locale('en');

    for (var index = 0; index < modules.length; index++) {
      await t.pumpWidget(const SizedBox());
      await t.pumpWidget(
        MaterialApp(
          locale: const Locale('en'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          builder: (context, child) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: const TextScaler.linear(AppSettings.maxTextScale),
            ),
            child: child!,
          ),
          home: ModuleQuizPage(modules: modules, index: index, repo: repo),
        ),
      );
      await t.pumpAndSettle();
      expect(find.byType(RubyText), findsOneWidget);

      Future<void> press(Finder f) async {
        await t.ensureVisible(f);
        await t.pump();
        await t.tap(f);
        await t.pumpAndSettle();
      }

      while (find.text('A').evaluate().isNotEmpty) {
        await press(find.text('A'));
        final last = find.text(tr.seeResult.toUpperCase());
        await press(
          last.evaluate().isNotEmpty
              ? last
              : find.text(tr.nextLabel.toUpperCase()),
        );
      }
      // The result shows the whole story, romaji and all.
      await t.scrollUntilVisible(
        find.byType(RubyText),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      expect(t.takeException(), isNull, reason: modules[index].name);
    }
  });
}
