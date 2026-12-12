// Renders Kotoba's visual kit to PNG files, using the app's own widgets.
//
//   flutter test tool/export_assets_test.dart
//
// Writes to <repo>/assets/ (override with EXPORT_DIR).
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kotoba_srs/kotoba_srs.dart';
import 'package:mobile/features/study/models/kanji.dart';
import 'package:mobile/features/study/widgets/card_parts.dart';
import 'package:mobile/features/study/widgets/flashcard.dart';
import 'package:mobile/features/study/widgets/kotoba_logo.dart';
import 'package:mobile/theme/app_theme.dart';

final _sample = Kanji(
  kanji: '一',
  meanings: const ['one'],
  onyomi: const ['イチ', 'イツ'],
  kunyomi: const ['ひと-', 'ひと.つ'],
  strokes: 1,
  jlpt: 'N5',
  radical: '一',
  mainReading: 'イチ',
  unicode: '4e00',
);

void main() {
  final out = Directory(Platform.environment['EXPORT_DIR'] ?? '../../assets');

  // The test binding draws every glyph as a box unless the fonts are loaded.
  setUpAll(() async {
    Future<void> load(String family, List<String> files) async {
      final loader = FontLoader(family);
      for (final f in files) {
        final bytes = File('assets/fonts/$f').readAsBytesSync();
        loader.addFont(
          Future.value(ByteData.sublistView(Uint8List.fromList(bytes))),
        );
      }
      await loader.load();
    }

    await load('ShipporiMincho', [
      'ShipporiMincho-Regular.ttf',
      'ShipporiMincho-Medium.ttf',
      'ShipporiMincho-Bold.ttf',
    ]);
    await load('PlexMono', [
      'IBMPlexMono-Regular.ttf',
      'IBMPlexMono-Medium.ttf',
      'IBMPlexMono-Bold.ttf',
    ]);
  });

  /// Renders [child] on [bg] (null = transparent) and saves it as [name].png.
  Future<void> shot(
    WidgetTester tester,
    String name,
    Widget child, {
    Color? bg = const Color(0xFFFFFFFF),
    EdgeInsets pad = const EdgeInsets.all(24),
    Size view = const Size(460, 850),
    Future<void> Function()? before,
  }) async {
    tester.view.physicalSize = view * 3;
    tester.view.devicePixelRatio = 3;
    final key = GlobalKey();
    await tester.pumpWidget(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.build(kt),
        home: Align(
          alignment: Alignment.topLeft,
          child: RepaintBoundary(
            key: key,
            child: Material(
              type: MaterialType.transparency,
              child: Container(color: bg, padding: pad, child: child),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await before?.call();
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    await tester.runAsync(() async {
      final image = await boundary.toImage(pixelRatio: 3);
      final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
      final file = File('${out.path}/$name.png');
      file.parent.createSync(recursive: true);
      file.writeAsBytesSync(bytes!.buffer.asUint8List());
    });
  }

  Widget seal({required bool onInk, double size = 256}) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    color: onInk ? KColors.ink : KColors.paper,
    child: Text(
      '言',
      style: KText.serif(
        size: size * 0.56,
        weight: FontWeight.w500,
        color: onInk ? KColors.paper : KColors.ink,
        height: 1,
      ),
    ),
  );

  Widget answer(String label, String time, bool dark) => Container(
    width: 170,
    height: 60,
    margin: const EdgeInsets.only(right: 6, bottom: 6),
    decoration: BoxDecoration(
      color: dark ? KColors.ink : KColors.card,
      border: Border.all(color: KColors.ink, width: 3),
      boxShadow: [BoxShadow(color: KColors.ink, offset: const Offset(3, 3))],
    ),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          label,
          style: KText.mono(
            size: 12,
            weight: FontWeight.w700,
            letterSpacing: 2.5,
            color: dark ? KColors.card : KColors.ink,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          time,
          style: KText.mono(
            size: 12,
            color: dark ? KColors.card : KColors.inkSoft,
          ),
        ),
      ],
    ),
  );

  testWidgets('logo', (t) async {
    await shot(
      t,
      'logo/kotoba-logo',
      const KotobaLogo(size: 128),
      view: const Size(680, 200),
      pad: const EdgeInsets.all(36),
    );
    await shot(
      t,
      'logo/kotoba-logo-transparent',
      const KotobaLogo(size: 128),
      bg: null,
      view: const Size(680, 200),
      pad: const EdgeInsets.all(36),
    );
    await shot(
      t,
      'logo/seal-ink',
      seal(onInk: true),
      pad: EdgeInsets.zero,
      view: const Size(256, 256),
    );
    await shot(
      t,
      'logo/seal-paper',
      seal(onInk: false),
      pad: const EdgeInsets.all(0),
      view: const Size(256, 256),
    );
  });

  testWidgets('card parts', (t) async {
    await shot(
      t,
      'card/glyph-bold',
      BoldGlyph('言', 240),
      view: const Size(340, 340),
    );
    await shot(
      t,
      'card/halftone-band',
      const SizedBox(width: 380, height: 170, child: HalftoneBand()),
      pad: EdgeInsets.zero,
      view: const Size(380, 170),
    );
    await shot(
      t,
      'card/perforation',
      Container(
        width: 380,
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: KColors.card,
          border: Border.all(color: KColors.ink, width: cardFrameWidth),
        ),
        padding: const EdgeInsets.symmetric(vertical: 14),
        child: const PerforationLine(),
      ),
      pad: const EdgeInsets.all(12),
      view: const Size(404, 90),
    );
    await shot(
      t,
      'card/plates',
      const Wrap(
        spacing: 12,
        runSpacing: 12,
        children: [
          PlateBox('N5 · U+4E00'),
          PlateBox('1 STROKE'),
          PlateBox('LEARNING'),
        ],
      ),
      view: const Size(420, 70),
    );
    await shot(
      t,
      'card/answer-buttons',
      Wrap(
        children: [
          answer('AGAIN', '10m', true),
          answer('HARD', '1d', false),
          answer('GOOD', '4d', false),
          answer('EASY', '14d', false),
        ],
      ),
      view: const Size(420, 170),
    );
  });

  testWidgets('card front and back', (t) async {
    Widget card() => Flashcard(
      kanji: _sample,
      phaseLabel: 'New',
      previews: const {
        Rating.again: '10m',
        Rating.hard: '1d',
        Rating.good: '4d',
        Rating.easy: '14d',
      },
    );
    await shot(
      t,
      'card/card-front',
      card(),
      pad: const EdgeInsets.fromLTRB(24, 24, 36, 36),
    );
    await shot(
      t,
      'card/card-back',
      card(),
      pad: const EdgeInsets.fromLTRB(24, 24, 36, 36),
      before: () async {
        await t.tap(find.byType(Flashcard));
        await t.pumpAndSettle();
      },
    );
  });
}
