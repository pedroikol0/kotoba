import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// The Kippu mark: a katakana ツ, the small "tsu" that makes the double p of
/// きっぷ (ticket). Outlined heavily and casting the same hard shadow as the
/// app's cards.
///
/// Drawn in code so the app, the launcher icons and the publicity art all
/// come from the same three strokes. Never redraw it by hand elsewhere.
class KippuMarkPainter extends CustomPainter {
  const KippuMarkPainter({
    required this.ink,
    required this.fill,
    this.solid = false,
  });

  final Color ink;

  /// What shows inside the outline: the colour behind the mark.
  final Color fill;

  /// A plain ツ in [ink], for sizes too small for outline and shadow.
  final bool solid;

  /// The square the strokes occupy, shadow included, in drawing units.
  static const _box = Rect.fromLTWH(19, 20, 90, 90);
  static const _solidBox = Rect.fromLTWH(22, 22, 75, 75);
  static const _shadow = Offset(7, 7);

  static Path _outline() => Path()
    ..moveTo(29, 32)
    ..lineTo(43, 56)
    ..moveTo(54, 26)
    ..lineTo(68, 50)
    ..moveTo(90, 27)
    ..cubicTo(89, 60, 70, 82, 30, 91);

  /// The same strokes, ending short so the outline closes their tips.
  static Path _inside() => Path()
    ..moveTo(31.5, 36)
    ..lineTo(40.5, 52)
    ..moveTo(56.5, 30)
    ..lineTo(65.5, 46)
    ..moveTo(90, 32)
    ..cubicTo(88, 60, 70, 80, 35, 90);

  static Paint _stroke(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width;

  @override
  void paint(Canvas canvas, Size size) {
    final box = solid ? _solidBox : _box;
    // A layer of its own, so cutting out never reaches what is underneath.
    if (fill.a == 0) {
      canvas.saveLayer(null, Paint());
    } else {
      canvas.save();
    }
    canvas.scale(size.width / box.width, size.height / box.height);
    canvas.translate(-box.left, -box.top);
    if (solid) {
      canvas.drawPath(_outline(), _stroke(ink, 17));
    } else {
      // A hair wider: where a shadow meets the next stroke, no seam shows.
      canvas.drawPath(_outline().shift(_shadow), _stroke(ink, 22.6));
      canvas.drawPath(_outline(), _stroke(ink, 22));
      // With nothing behind it, the inside has to be cut out of the ink.
      final inside = _stroke(fill, 11);
      if (fill.a == 0) inside.blendMode = BlendMode.clear;
      canvas.drawPath(_inside(), inside);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant KippuMarkPainter old) =>
      old.ink != ink || old.fill != fill || old.solid != solid;
}

/// The mark alone, in the current theme's colours.
class KippuMark extends StatelessWidget {
  const KippuMark({
    super.key,
    this.size = 64,
    this.ink,
    this.fill,
    this.solid = false,
  });

  final double size;
  final Color? ink, fill;
  final bool solid;

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(size),
    painter: KippuMarkPainter(
      ink: ink ?? KColors.ink,
      fill: fill ?? KColors.paper,
      solid: solid,
    ),
  );
}

/// The mark and, beside it, the name with きっぷ underneath.
class KippuLogo extends StatelessWidget {
  const KippuLogo({super.key, this.size = 64, this.ink, this.fill});

  final double size;
  final Color? ink, fill;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Kippu',
    excludeSemantics: true,
    child: Row(
      mainAxisSize: MainAxisSize.min,
      // A Latin name: the mark stays on its left in every language.
      textDirection: TextDirection.ltr,
      children: [
        KippuMark(size: size, ink: ink, fill: fill),
        SizedBox(width: size * 0.2),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          textDirection: TextDirection.ltr,
          children: [
            Text(
              'Kippu',
              style: KText.serif(
                size: size * 0.56,
                weight: FontWeight.w700,
                letterSpacing: -1,
                height: 1,
                color: ink,
              ),
            ),
            SizedBox(height: size * 0.16),
            Text(
              'きっぷ',
              style: KText.serif(
                size: size * 0.2,
                color: ink ?? KColors.inkSoft,
                height: 1,
              ).copyWith(letterSpacing: size * 0.08),
            ),
          ],
        ),
      ],
    ),
  );
}

/// The main signature: the ツ over きっぷ. [KippuLogo] is the variant for
/// narrow strips such as the top bar.
class KippuStack extends StatelessWidget {
  const KippuStack({super.key, this.size = 96, this.ink, this.fill});

  /// The size of the mark; the word under it follows.
  final double size;
  final Color? ink, fill;

  @override
  Widget build(BuildContext context) => Semantics(
    label: 'Kippu',
    excludeSemantics: true,
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        KippuMark(size: size, ink: ink, fill: fill),
        SizedBox(height: size * 0.06),
        Text(
          'きっぷ',
          textDirection: TextDirection.ltr,
          style: TextStyle(
            fontFamily: 'KanaDigital',
            fontSize: size * 0.28,
            fontWeight: FontWeight.w700,
            height: 1,
            color: ink ?? KColors.ink,
          ),
        ),
      ],
    ),
  );
}

/// The round badge, for profile pictures and stamps.
class KippuBadge extends StatelessWidget {
  const KippuBadge({super.key, this.size = 120, this.ink, this.fill});

  final double size;
  final Color? ink, fill;

  @override
  Widget build(BuildContext context) {
    final paper = fill ?? KColors.paper;
    final dark = ink ?? KColors.ink;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: dark, shape: BoxShape.circle),
      child: Container(
        width: size * 0.9,
        height: size * 0.9,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: paper, width: size * 0.018),
        ),
        child: KippuMark(size: size * 0.58, ink: paper, fill: dark),
      ),
    );
  }
}
