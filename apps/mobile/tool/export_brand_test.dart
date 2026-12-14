// Renders every launcher icon, favicon, splash image and logo file from the
// mark in lib/brand, so none of them can drift from it.
//
//   flutter test tool/export_brand_test.dart
//
// Writes into the platform folders of the app and into <repo>/assets/logo/.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kippu/brand/brand_colors.dart';
import 'package:kippu/brand/dots.dart';
import 'package:kippu/brand/kippu_mark.dart';
import 'package:kippu/theme/app_theme.dart';

import 'render.dart';

enum Shape {
  /// Edge to edge, for platforms that cut the corners themselves.
  square,

  /// A rounded tile filling the image.
  rounded,

  /// A rounded tile with the margin desktop icons leave around it.
  tile,

  /// Only the mark, on nothing.
  none,
}

Future<void> render(
  String path,
  int px, {
  Shape shape = Shape.square,
  Color background = Brand.cream,
  Color ink = Brand.ink,
  double mark = 0.66,
  bool? solid,
}) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  final all = Offset.zero & Size.square(px.toDouble());
  final paint = Paint()..color = background;
  switch (shape) {
    case Shape.square:
      canvas.drawRect(all, paint);
    case Shape.rounded:
      canvas.drawRRect(
        RRect.fromRectAndRadius(all, Radius.circular(px * 0.22)),
        paint,
      );
    case Shape.tile:
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          all.deflate(px * 0.1),
          Radius.circular(px * 0.18),
        ),
        paint,
      );
    case Shape.none:
      break;
  }
  // Outline and shadow blur into a blot when tiny.
  final plain = solid ?? px <= 40;
  final side = px * mark * (plain ? 0.94 : 1);
  canvas.translate((px - side) / 2, (px - side) / 2);
  KippuMarkPainter(
    ink: ink,
    fill: background,
    solid: plain,
  ).paint(canvas, Size.square(side));
  final image = await recorder.endRecording().toImage(px, px);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  File(path)
    ..parent.createSync(recursive: true)
    ..writeAsBytesSync(bytes!.buffer.asUint8List());
}

/// The size of a PNG that is already there, so a set of icons keeps its sizes.
int widthOf(File png) {
  final b = png.readAsBytesSync();
  return b[16] << 24 | b[17] << 16 | b[18] << 8 | b[19];
}

void main() {
  test('icons, favicon, splash and logo files', () async {
    const res = 'android/app/src/main/res';
    const densities = {
      'mdpi': 1.0,
      'hdpi': 1.5,
      'xhdpi': 2.0,
      'xxhdpi': 3.0,
      'xxxhdpi': 4.0,
    };
    for (final MapEntry(key: d, value: scale) in densities.entries) {
      await render(
        '$res/mipmap-$d/ic_launcher.png',
        (48 * scale).round(),
        shape: Shape.rounded,
        mark: 0.68,
      );
      // Adaptive icon: the launcher masks all but the middle two thirds.
      await render(
        '$res/mipmap-$d/ic_launcher_foreground.png',
        (108 * scale).round(),
        shape: Shape.none,
        mark: 0.48,
      );
    }
    await render(
      '$res/drawable-nodpi/launch_mark.png',
      384,
      shape: Shape.none,
      mark: 1,
    );
    await render(
      '$res/drawable-night-nodpi/launch_mark.png',
      384,
      shape: Shape.none,
      ink: Brand.cream,
      background: Brand.ink,
      mark: 1,
    );

    for (final size in [192, 512]) {
      await render('web/icons/Icon-$size.png', size, shape: Shape.rounded);
      await render('web/icons/Icon-maskable-$size.png', size, mark: 0.56);
    }
    // A browser tab is too small for the shadow.
    await render(
      'web/favicon.png',
      64,
      shape: Shape.rounded,
      background: Brand.ink,
      ink: Brand.cream,
      mark: 0.76,
      solid: true,
    );

    for (final (folder, shape) in [
      ('ios/Runner/Assets.xcassets/AppIcon.appiconset', Shape.square),
      ('macos/Runner/Assets.xcassets/AppIcon.appiconset', Shape.tile),
    ]) {
      for (final f in Directory(folder).listSync().whereType<File>()) {
        if (!f.path.endsWith('.png')) continue;
        await render(
          f.path,
          widthOf(f),
          shape: shape,
          mark: shape == Shape.tile ? 0.54 : 0.66,
        );
      }
    }
  });

  testWidgets('logo variants, dot patterns and the widget preview', (t) async {
    await loadFonts();
    kt = artTheme;
    const logo = '../../assets/logo';
    const clear = Colors.transparent;

    Future<void> save(
      String path,
      int w,
      int h,
      Widget child, [
      Color background = clear,
    ]) => savePng(t, path, w, h, child, background: background);

    for (final (name, ink, paper, background) in const [
      ('cream', Brand.ink, Brand.cream, Brand.cream),
      ('ink', Brand.cream, Brand.ink, Brand.ink),
      ('transparent', Brand.ink, clear, clear),
      // For dark shirts and photos.
      ('transparent-light', Brand.cream, clear, clear),
    ]) {
      await save(
        '$logo/principal-$name.png',
        1024,
        1024,
        Center(
          child: KippuStack(size: 340, ink: ink, fill: paper),
        ),
        background,
      );
      await save(
        '$logo/horizontal-$name.png',
        1200,
        480,
        Center(
          child: _Horizontal(ink: ink, fill: paper),
        ),
        background,
      );
      await save(
        '$logo/mark-$name.png',
        1024,
        1024,
        Center(
          child: KippuMark(size: 420, ink: ink, fill: paper),
        ),
        background,
      );
    }
    await save(
      '$logo/badge-ink.png',
      1024,
      1024,
      const KippuBadge(size: 512, ink: Brand.ink, fill: Brand.cream),
    );
    await save(
      '$logo/badge-cream.png',
      1024,
      1024,
      const KippuBadge(size: 512, ink: Brand.cream, fill: Brand.ink),
    );

    for (final style in Dots.values) {
      for (final (name, color) in const [
        ('ink', Brand.ink),
        ('cream', Brand.cream),
      ]) {
        await save(
          '../../assets/patterns/dots-${style.name}-$name.png',
          1080,
          1080,
          CustomPaint(painter: DotsPainter(style, color: color, gap: 16)),
        );
      }
    }

    await save(
      'android/app/src/main/res/drawable-nodpi/widget_preview.png',
      646,
      306,
      // The same margin as the layout: launchers round the corners.
      const Center(child: WidgetPicture()),
    );
  });

  test('app icons of the small sizes', () async {
    const logo = '../../assets/logo';
    await render('$logo/app-icon.png', 1024, shape: Shape.rounded);
    await render(
      '$logo/mark-small.png',
      256,
      background: Brand.ink,
      ink: Brand.cream,
      solid: true,
      mark: 0.76,
    );
  });
}

/// The signature for narrow strips, with its colours given.
class _Horizontal extends StatelessWidget {
  const _Horizontal({required this.ink, required this.fill});
  final Color ink, fill;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    textDirection: TextDirection.ltr,
    children: [
      KippuMark(size: 150, ink: ink, fill: fill),
      const SizedBox(width: 30),
      Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Kippu',
            style: TextStyle(
              fontFamily: 'ShipporiMincho',
              fontSize: 108,
              fontWeight: FontWeight.w700,
              height: 1.1,
              color: ink,
            ),
          ),
          Text(
            'きっぷ',
            style: TextStyle(
              fontFamily: 'KanaDigital',
              fontSize: 36,
              letterSpacing: 12,
              height: 1,
              color: ink,
            ),
          ),
        ],
      ),
    ],
  );
}
