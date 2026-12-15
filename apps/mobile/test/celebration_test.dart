import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kippu/features/celebrate/celebration_page.dart';
import 'package:kippu/features/celebrate/moment.dart';
import 'package:kippu/features/settings/app_settings.dart';
import 'package:kippu/features/study/repositories/srs_repository.dart';
import 'package:kippu/l10n/locale_controller.dart';

void main() {
  late Box meta;

  setUpAll(() async {
    await Hive.openBox('srs_cards', bytes: Uint8List(0));
    meta = await Hive.openBox('srs_meta', bytes: Uint8List(0));
    KLocale.instance.resolved = const Locale('en');
  });

  setUp(() => meta.clear());

  Widget host(Moment moment) => MaterialApp(
    home: Builder(
      builder: (context) => TextButton(
        onPressed: () => celebrate(context, moment),
        child: const Text('go'),
      ),
    ),
  );

  testWidgets('arrives, settles and is dismissed', (tester) async {
    await tester.pumpWidget(host(Moment.review(3)));
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(find.text('3 answers in this session.'), findsOneWidget);
    await tester.tap(find.text('CONTINUE'));
    await tester.pumpAndSettle();
    expect(find.byType(CelebrationPage), findsNothing);
  });

  testWidgets('finishing the day cannot be shared, a milestone can', (
    tester,
  ) async {
    await tester.pumpWidget(host(Moment.review(3)));
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(find.text('SHARE'), findsNothing);
    await tester.tap(find.text('CONTINUE'));
    await tester.pumpAndSettle();

    await tester.pumpWidget(host(Moment.quiz('Numbers')));
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(find.text('SHARE'), findsOneWidget);
  });

  testWidgets('is not shown when turned off', (tester) async {
    await tester.runAsync(() => AppSettings.instance.setCelebrations(false));
    await tester.pumpWidget(host(Moment.challenge('01:00')));
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    expect(find.byType(CelebrationPage), findsNothing);
  });

  test('the looks take turns', () async {
    final moment = Moment.exam('N5');
    final seen = [for (var i = 0; i < 4; i++) await nextLook(moment, meta)];
    expect(seen, [...moment.looks, moment.looks.first]);
  });

  test('a streak mark is celebrated once a day', () async {
    final srs = SrsRepository();
    final now = DateTime(2026, 12, 14, 12);
    for (var i = 2; i >= 0; i--) {
      await srs.markStudied(now.subtract(Duration(days: i)));
    }
    expect(await reachedStreak(srs, meta, now), 3);
    expect(await reachedStreak(srs, meta, now), isNull);
  });
}
