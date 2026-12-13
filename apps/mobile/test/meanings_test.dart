import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/features/study/repositories/kanji_meanings.dart';
import 'package:mobile/features/study/repositories/kanji_repository.dart';
import 'package:mobile/l10n/locale_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every N5 kanji has its meanings in every language', () {
    final n5 =
        jsonDecode(File('assets/kanji/n5.json').readAsStringSync()) as List;
    for (final lang in KanjiMeanings.languages) {
      final table =
          jsonDecode(File('assets/meanings/$lang.json').readAsStringSync())
              as Map;
      for (final k in n5) {
        expect(table[k['kanji']], isNotEmpty, reason: '$lang ${k['kanji']}');
      }
    }
  });

  test('meanings follow the language, with English as fallback', () async {
    final repo = KanjiRepository();
    final one = (await repo.loadJLPT('N5')).firstWhere((k) => k.kanji == '一');
    KLocale.instance.resolved = const Locale('pt');
    expect(one.localMeanings, ['um']);
    KLocale.instance.resolved = const Locale('en');
    expect(one.localMeanings, one.meanings);
    // Chinese is only written for N5 so far.
    final n4 = (await repo.loadJLPT('N4')).first;
    KLocale.instance.resolved = const Locale('zh');
    expect(n4.localMeanings, n4.meanings);
    KLocale.instance.resolved = const Locale('en');
  });
}
