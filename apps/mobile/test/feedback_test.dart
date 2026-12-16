import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kippu/features/guide/guide.dart';
import 'package:kippu/features/guide/guide_art.dart';
import 'package:kippu/features/guide/guide_page.dart';
import 'package:kippu/features/kana/kana_exam.dart';
import 'package:kippu/features/kana/kana_stories.dart';
import 'package:kippu/features/kana/kana_texts.dart';
import 'package:kippu/features/kana/kana_words.dart';
import 'package:kippu/features/settings/app_settings.dart';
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
    final rows = jsonDecode(File('assets/guide/guide.json').readAsStringSync());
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

  test('every basic kana has a kanji it came from, in every language', () {
    for (final script in KanaScript.values) {
      for (final g in allKana({script})) {
        expect(originOf(g.char), isNotNull, reason: g.char);
      }
    }
    for (final l in ['en', 'pt', 'es', 'zh', 'hi', 'ar']) {
      KLocale.instance.resolved = Locale(l);
      expect(tr.kanaOrigin('安'), contains('安'), reason: l);
    }
  });

  test('the traps of the table point at notes that exist', () async {
    final ids = (await loadGuide()).map((t) => t.id).toSet();
    for (final g in allKana({
      KanaScript.hiragana,
      KanaScript.katakana,
    }, marked: true)) {
      final topic = hintTopicFor(g.char);
      if (topic != null) expect(ids, contains(topic), reason: g.char);
    }
    expect(hintTopicFor('ふ'), 'sounds5');
    expect(hintTopicFor('ぱ'), 'dakuten');
    expect(hintTopicFor('ら'), 'nol');
    expect(hintTopicFor('ソ'), 'lookalike');
    expect(hintTopicFor('あ'), isNull);
  });

  group('the (!) that pulses', () {
    late Box meta;
    setUpAll(() async {
      meta = await Hive.openBox('srs_meta', bytes: Uint8List(0));
    });
    setUp(() => meta.clear());

    Widget host(Widget bar) => MaterialApp(
      home: Scaffold(appBar: AppBar(actions: [bar])),
    );

    testWidgets('beats until its note has been opened', (tester) async {
      await tester.pumpWidget(
        host(const GuideButton(topic: 'dakuten', hint: true)),
      );
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is CustomPaint &&
              w.painter.runtimeType.toString() == '_BeatPainter',
        ),
        findsOneWidget,
      );
      await tester.runAsync(() => AppSettings.instance.setHintSeen('dakuten'));
      await tester.pump();
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is CustomPaint &&
              w.painter.runtimeType.toString() == '_BeatPainter',
        ),
        findsNothing,
      );
    });

    testWidgets('stays quiet without a hint', (tester) async {
      await tester.pumpWidget(host(const GuideButton(topic: 'dakuten')));
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is CustomPaint &&
              w.painter.runtimeType.toString() == '_BeatPainter',
        ),
        findsNothing,
      );
    });
  });

  test('every kana has a story in the three languages written for it', () {
    for (final script in KanaScript.values) {
      for (final g in allKana({script})) {
        expect(hasStory(g.char), isTrue, reason: g.char);
      }
    }
    for (final l in ['en', 'pt', 'es', 'zh']) {
      KLocale.instance.resolved = Locale(l);
      expect(storyOf('あ'), isNotEmpty, reason: l);
    }
  });

  test('every kana has its strokes, in order', () {
    final all =
        jsonDecode(File('assets/kana/strokes.json').readAsStringSync())
            as Map<String, dynamic>;
    for (final script in KanaScript.values) {
      for (final g in allKana({script})) {
        expect((all[g.char] as List).isNotEmpty, isTrue, reason: g.char);
      }
    }
    expect((all['あ'] as List), hasLength(3));
    expect((all['ん'] as List), hasLength(1));
  });

  test('the reading texts say something in every language', () {
    for (final l in ['en', 'pt', 'es', 'zh', 'hi', 'ar']) {
      KLocale.instance.resolved = Locale(l);
      for (final t in kanaTexts) {
        expect(t.title, isNotEmpty, reason: l);
        for (final line in t.lines) {
          expect(line.meaning, isNotEmpty, reason: '$l ${line.japanese}');
        }
      }
    }
    expect(kanaTexts.where((t) => t.katakana), isNotEmpty);
  });

  test('an exam has 24 questions, each with its answer among the choices', () {
    for (var i = 0; i < 20; i++) {
      final exam = buildExam();
      expect(exam, hasLength(examLength));
      for (final q in exam) {
        expect(q.choices, contains(q.answer));
        expect(q.choices.toSet(), hasLength(q.choices.length));
      }
    }
  });
}
