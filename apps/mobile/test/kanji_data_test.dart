import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/features/study/models/kanji.dart';

const _levels = ['N5', 'N4', 'N3', 'N2', 'N1'];

List<Kanji> _load(String level) {
  final raw = File(
    'assets/kanji/${level.toLowerCase()}.json',
  ).readAsStringSync();
  return (jsonDecode(raw) as List)
      .map((e) => Kanji.fromJson(e as Map<String, dynamic>))
      .toList();
}

void main() {
  for (final level in _levels) {
    group(level, () {
      test('parses into valid Kanji entries', () {
        final list = _load(level);
        expect(list, isNotEmpty);
        for (final k in list) {
          expect(k.kanji, isNotEmpty);
          expect(k.meanings, isNotEmpty, reason: k.kanji);
          expect(k.strokes, greaterThan(0), reason: k.kanji);
          expect(k.jlpt, level, reason: k.kanji);
        }
      });

      test('kanji are unique within the level', () {
        final chars = _load(level).map((k) => k.kanji).toList();
        expect(chars.toSet().length, chars.length);
      });
    });
  }

  test('a kanji appears in only one level', () {
    final all = [for (final l in _levels) ..._load(l).map((k) => k.kanji)];
    expect(all.toSet().length, all.length);
  });

  test('stroke data matches the stroke count for every kanji', () {
    for (final l in _levels) {
      for (final k in _load(l)) {
        expect(k.strokePaths.length, k.strokes, reason: '${k.kanji} ($l)');
      }
    }
  });

  test('every example sentence has Japanese text and a translation', () {
    for (final l in _levels) {
      for (final k in _load(l)) {
        for (final e in k.examples) {
          expect(e.japanese, isNotEmpty, reason: '${k.kanji} ($l)');
          expect(e.translation, isNotEmpty, reason: '${k.kanji} ($l)');
        }
      }
    }
  });

  test('N5 has the expected 79 kanji', () {
    expect(_load('N5').length, 79);
  });
}
