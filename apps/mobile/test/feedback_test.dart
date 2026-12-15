import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kippu/features/guide/guide.dart';
import 'package:kippu/features/guide/guide_art.dart';
import 'package:kippu/features/guide/guide_page.dart';
import 'package:kippu/features/kana/kana_words.dart';
import 'package:kippu/l10n/locale_controller.dart';
import 'package:kippu_kana/kippu_kana.dart';

void main() {
  test('[[marked]] parts of a note are set apart', () {
    final span = highlighted('the [[i]] and [[u]]', const TextStyle());
    final parts = span.children!.cast<TextSpan>();
    expect(parts.map((p) => p.text!.trim()), ['the', 'i', 'and', 'u']);
    expect(parts[1].style!.backgroundColor, isNotNull);
    expect(parts[0].style, isNull);
  });

  test('every note has its marks closed and the vowels stand out', () async {
    final rows = jsonDecode(File('assets/guide/guide.json').readAsStringSync());
    for (final t in rows as List) {
      for (final e in (t['body'] as Map).entries) {
        final text = e.value as String;
        expect(
          '[['.allMatches(text).length,
          ']]'.allMatches(text).length,
          reason: '${e.key} ${t['id']}',
        );
        if (t['id'] == 'vowels' || t['id'] == 'devoicing') {
          expect(text, contains('[[i]]'), reason: '${e.key} ${t['id']}');
          expect(text, contains('[[u]]'), reason: '${e.key} ${t['id']}');
        }
        if (t['id'] == 'dakuten') {
          expect(text, contains('[[b]]'), reason: '${e.key} dakuten');
          expect(text, contains('[[p]]'), reason: '${e.key} dakuten');
        }
      }
    }
  });

  test('the kanji examples read as they are written', () {
    final rows = jsonDecode(File('assets/guide/guide.json').readAsStringSync());
    final kanji = (rows as List).firstWhere((t) => t['id'] == 'kanji');
    // 休 alone is read "kyū" by a voice: with the む it is "yasumu".
    expect(kanji['examples'].map((e) => e['ja']), contains('休む'));
    expect(kanji['examples'].map((e) => e['romaji']), contains('yasumu'));
    final onkun = rows.firstWhere((t) => t['id'] == 'onkun');
    // ON is explained first, as in the title.
    expect(onkun['examples'].first['romaji'], contains('ON'));
    expect(
      (onkun['body']['en'] as String).indexOf('ON'),
      lessThan((onkun['body']['en'] as String).indexOf('KUN')),
    );
  });

  test('every hiragana has a word to remember it by', () {
    for (final g in allKana([KanaScript.hiragana])) {
      final w = wordFor(g.char);
      expect(w, isNotNull, reason: g.char);
      expect(w!.japanese, isNotEmpty);
      for (final code in ['en', 'pt', 'es', 'zh', 'hi', 'ar']) {
        KLocale.instance.resolved = Locale(code);
        expect(w.meaning, isNotEmpty, reason: '${g.char} $code');
      }
    }
    KLocale.instance.resolved = const Locale('en');
  });

  test('marked kana are shown as the plain kana plus the mark', () {
    final marked = [
      for (final row in kanaRows(KanaScript.hiragana, marked: true))
        if (row.marked) ...row.gana,
    ];
    expect(marked, hasLength(25));
    for (final g in marked) {
      expect(markedFrom(g.char), isNotNull, reason: g.char);
    }
    expect(markedFrom('が'), (base: 'か', mark: '゛'));
    expect(markedFrom('ば'), (base: 'は', mark: '゛'));
    expect(markedFrom('ぱ'), (base: 'は', mark: '゜'));
    expect(markedFrom('か'), isNull);
    expect(toHiragana('ガ'), 'が');
    expect(isKatakana('ガ'), isTrue);
    expect(isKatakana('が'), isFalse);
  });

  test('every drawing named by a note exists', () {
    final rows = jsonDecode(
      File('assets/guide/guide.json').readAsStringSync(),
    );
    final named = {
      for (final t in rows as List)
        if (t['art'] != null) t['art'] as String,
    };
    expect(named, isNotEmpty);
    expect(GuideArt.ids.containsAll(named), isTrue, reason: '$named');
    // And the other way: no drawing is left unused.
    expect(named.containsAll(GuideArt.ids), isTrue, reason: '${GuideArt.ids}');
  });

  test('the study section is there, before the sounds', () {
    expect(guideSections.indexOf('study'), 1);
  });
}
