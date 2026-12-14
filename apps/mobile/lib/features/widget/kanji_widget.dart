import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../../l10n/locale_controller.dart';
import '../study/models/kanji.dart';
import '../study/repositories/kanji_meanings.dart';

/// Answered by MainActivity.kt: the widget exists on Android only.
const _channel = MethodChannel('kippu/widget');

bool get hasKanjiWidget =>
    !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

/// The kanji of a day, the same on the home screen and on the widget.
Kanji kanjiOfDay(List<Kanji> list, DateTime now) {
  // Noon, so that a day made shorter by summer time does not repeat one.
  final noon = DateTime(now.year, now.month, now.day, 12);
  return list[noon.difference(DateTime(2024)).inDays % list.length];
}

/// What the widget shows in the two months from [now], so it keeps changing
/// while the app is closed.
String kanjiWidgetData(List<Kanji> list, DateTime now) {
  String two(int n) => '$n'.padLeft(2, '0');
  return jsonEncode({
    'label': tr.kanjiOfTheDay,
    'days': [
      for (var i = 0; i < 60; i++)
        if (DateTime(now.year, now.month, now.day + i) case final day)
          if (kanjiOfDay(list, day) case final k)
            {
              'date': '${day.year}-${two(day.month)}-${two(day.day)}',
              'kanji': k.kanji,
              'meaning': k.localMeanings.take(2).join(', '),
              'reading': k.mainReading,
            },
    ],
  });
}

Future<void> updateKanjiWidget(List<Kanji> list) async {
  if (!hasKanjiWidget || list.isEmpty) return;
  try {
    await _channel.invokeMethod(
      'update',
      kanjiWidgetData(list, DateTime.now()),
    );
  } on MissingPluginException {
    // Tests, and builds without the native side.
  }
}

/// Asks the launcher to place the widget. False when it has to be done by hand.
Future<bool> pinKanjiWidget() async {
  try {
    return await _channel.invokeMethod<bool>('pin') ?? false;
  } on MissingPluginException {
    return false;
  }
}
