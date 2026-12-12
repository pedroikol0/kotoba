import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/l10n/locale_controller.dart';
import 'package:mobile/features/study/format.dart';

void main() {
  const langs = ['en', 'zh', 'hi', 'es', 'ar', 'pt'];

  Map<String, dynamic> arb(String l) =>
      jsonDecode(File('lib/l10n/app_$l.arb').readAsStringSync());

  test('every language has exactly the keys of English', () {
    final keys = arb('en').keys.where((k) => !k.startsWith('@')).toSet();
    for (final l in langs) {
      final k = arb(l).keys.where((k) => !k.startsWith('@')).toSet();
      expect(k.difference(keys), isEmpty, reason: '$l has extra keys');
      expect(keys.difference(k), isEmpty, reason: '$l is missing keys');
    }
  });

  test('no translation is empty and placeholders match English', () {
    final en = arb('en');
    final ph = RegExp(r'\{(\w+)[,}]');
    for (final l in langs) {
      final a = arb(l);
      for (final k in en.keys.where((k) => !k.startsWith('@'))) {
        expect((a[k] as String).trim(), isNotEmpty, reason: '$l.$k');
        final want = ph.allMatches(en[k]).map((m) => m[1]).toSet();
        final got = ph.allMatches(a[k]).map((m) => m[1]).toSet();
        expect(got, want, reason: '$l.$k placeholders');
      }
    }
  });

  test('durations and dates follow the language', () {
    KLocale.instance.resolved = const Locale('es');
    expect(shortDuration(const Duration(minutes: 10)), tr.durMinutes('10'));
    final now = DateTime(2026, 1, 1, 9);
    expect(whenLabel(now.add(const Duration(days: 1)), now), tr.whenTomorrow);
    KLocale.instance.resolved = const Locale('en');
  });
}
