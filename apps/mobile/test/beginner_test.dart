import 'dart:typed_data';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kippu/features/guide/guide.dart';
import 'package:kippu/features/settings/app_settings.dart';
import 'package:kippu/l10n/locale_controller.dart';
import 'package:flutter/material.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  tearDown(Hive.close);

  test('romaji follows the kana answer until chosen by hand', () async {
    final box = await Hive.openBox('beginner', bytes: Uint8List(0));
    final settings = AppSettings(box);
    expect(settings.romaji, isFalse);
    await settings.setKanaLevel('new');
    expect(settings.romaji, isTrue);
    await settings.setRomaji(false);
    expect(settings.romaji, isFalse);
  });

  test('every note of the guide is there in every language', () async {
    final topics = await loadGuide();
    expect(topics.map((t) => t.id).toSet(), hasLength(topics.length));
    expect(topics.map((t) => t.section).toSet(), guideSections.toSet());
    // The screens that open the guide at a note.
    for (final id in ['onkun', 'dakuten', 'particles', 'sokuon', 'keigo']) {
      expect(topics.any((t) => t.id == id), isTrue, reason: id);
    }
    for (final lang in ['en', 'pt', 'es', 'zh', 'hi', 'ar']) {
      KLocale.instance.resolved = Locale(lang);
      for (final t in topics) {
        expect(t.title, isNotEmpty, reason: '$lang ${t.id}');
        expect(t.body, isNotEmpty, reason: '$lang ${t.id}');
        for (final e in t.examples) {
          expect(e.meaning, isNotEmpty, reason: '$lang ${e.japanese}');
        }
      }
    }
    KLocale.instance.resolved = const Locale('en');
  });
}
