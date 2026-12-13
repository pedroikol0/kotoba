// The study screen: an answer button tapped twice rates one card only.
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:mobile/features/study/pages/study_page.dart';
import 'package:mobile/features/study/repositories/kanji_repository.dart';
import 'package:mobile/l10n/gen/app_localizations.dart';
import 'package:mobile/l10n/locale_controller.dart';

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

  tearDownAll(() async {
    await Hive.close();
    await dir.delete(recursive: true);
  });

  testWidgets('a double tap on an answer rates one card', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    Future<void> settle() async {
      for (var i = 0; i < 3; i++) {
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
        home: StudyPage(level: 'N5'),
      ),
    );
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
}
