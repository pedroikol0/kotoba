// What the app hands to the home screen widget.
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kippu/features/study/models/kanji.dart';
import 'package:kippu/features/widget/kanji_widget.dart';
import 'package:kippu/l10n/locale_controller.dart';

void main() {
  final list = [
    for (final k in const ['一', '二', '三', '四', '五', '六', '七'])
      Kanji(
        kanji: k,
        meanings: const ['a', 'b', 'c'],
        onyomi: const [],
        kunyomi: const [],
        strokes: 1,
        jlpt: 'N5',
        radical: k,
        mainReading: 'x',
        unicode: '4e00',
      ),
  ];

  test('two months of days, each with the kanji the app would show', () {
    KLocale.instance.resolved = const Locale('en');
    final now = DateTime(2026, 12, 13, 23, 50);
    final data = jsonDecode(kanjiWidgetData(list, now)) as Map<String, dynamic>;
    final days = data['days'] as List;

    expect(data['label'], 'Kanji of the day');
    expect(days.length, 60);
    expect(days.first['date'], '2026-12-13');
    expect(days.last['date'], '2027-02-10');
    expect(days.map((d) => d['date']).toSet().length, 60);
    expect(days.first['meaning'], 'a, b');
    for (var i = 0; i < 60; i++) {
      final day = DateTime(2026, 12, 13 + i, 8);
      expect(days[i]['kanji'], kanjiOfDay(list, day).kanji);
    }
    // The same all day, the next one tomorrow.
    expect(
      kanjiOfDay(list, DateTime(2026, 12, 13, 0, 1)),
      kanjiOfDay(list, now),
    );
    expect(
      kanjiOfDay(list, DateTime(2026, 12, 14, 0, 1)),
      isNot(kanjiOfDay(list, now)),
    );
  });
}
