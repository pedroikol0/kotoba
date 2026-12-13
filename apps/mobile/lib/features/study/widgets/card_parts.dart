import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

/// Width of the card frame; the perforation notches bite into it.
const cardFrameWidth = 4.0;

/// Radius of the punched notches at both ends of the perforation.
const _notchRadius = 11.0;

/// Height reserved for [PerforationLine]; its dashes run along the middle.
const perforationHeight = _notchRadius * 2;

/// The tear-off line shared by both sides of the card: a dashed rule that
/// ends in a half-circle punched out of each side of the frame.
///
/// Place it so its middle sits on the line, over a card whose inner area is
/// as wide as this widget; the notches reach out to the outer edge of the
/// frame ([cardFrameWidth] on each side).
///
/// A card with a hard shadow to its right must give its [shadow] width, and
/// stack a [ShadowNotch] over its right notch.
class PerforationLine extends StatelessWidget {
  const PerforationLine({super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
    height: perforationHeight,
    width: double.infinity,
    child: CustomPaint(painter: _PerforationPainter()),
  );
}

class _PerforationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;
    const edge = cardFrameWidth;
    canvas.save();
    canvas.clipRect(Rect.fromLTRB(-edge, 0, size.width + edge, size.height));

    // Dashes, spaced evenly between the two notches.
    final line = Paint()
      ..color = KColors.ink
      ..strokeWidth = 3;
    const gap = 7.0, target = 9.0;
    final start = _notchRadius - edge + 2;
    final span = size.width - 2 * start;
    final n = math.max(1, ((span + gap) / (target + gap)).round());
    final dash = (span - (n - 1) * gap) / n;
    for (var i = 0; i < n; i++) {
      final x = start + i * (dash + gap);
      canvas.drawLine(Offset(x, y), Offset(x + dash, y), line);
    }

    // Notches: holes through the card, so they show the paper behind it:
    // discs centred on the outer edge of the frame.
    final fill = Paint()..color = KColors.paper;
    final ring = Paint()
      ..color = KColors.ink
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;
    for (final cx in [-edge, size.width + edge]) {
      canvas.drawCircle(Offset(cx, y), _notchRadius, fill);
      canvas.drawCircle(Offset(cx, y), _notchRadius - 1.5, ring);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

/// The right notch of a card that casts a hard shadow. Where the frame and the
/// shadow run together they read as one thick edge, so the notch is outlined
/// just as thick, and opens through it to the paper.
///
/// It is [perforationHeight] tall and [width] wide, placed with its left side
/// [width] - [shadow] inside the card and its middle on the perforation.
class ShadowNotch extends StatelessWidget {
  const ShadowNotch(this.shadow, {super.key});

  final double shadow;

  static double widthFor(double shadow) =>
      _notchRadius + cardFrameWidth + shadow;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: widthFor(shadow),
    height: perforationHeight,
    child: CustomPaint(painter: _ShadowNotchPainter(shadow)),
  );
}

class _ShadowNotchPainter extends CustomPainter {
  _ShadowNotchPainter(this.shadow);

  final double shadow;

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;
    // The outer edge of the frame, where the notch is centred.
    final edge = size.width - shadow;
    canvas.clipRect(Offset.zero & size);

    canvas.drawCircle(
      Offset(edge, y),
      _notchRadius,
      Paint()..color = KColors.ink,
    );

    // The hole: a smaller disc moved right until the ink left of it is as
    // wide as frame and shadow together, then straight out past the shadow.
    const radius = _notchRadius - 3;
    final centre = edge - _notchRadius + cardFrameWidth + shadow + radius;
    final paper = Paint()..color = KColors.paper;
    canvas.drawCircle(Offset(centre, y), radius, paper);
    canvas.drawRect(
      Rect.fromLTRB(centre, y - radius, size.width, y + radius),
      paper,
    );
  }

  @override
  bool shouldRepaint(covariant _ShadowNotchPainter old) => true;
}

/// Grid of black dots, like a photocopied halftone; dots grow toward the
/// bottom edge.
class HalftoneBand extends StatelessWidget {
  const HalftoneBand({super.key});

  @override
  Widget build(BuildContext context) =>
      CustomPaint(painter: _HalftonePainter());
}

class _HalftonePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = KColors.ink;
    const step = 7.0;
    for (double y = step / 2; y < size.height; y += step) {
      final t = y / size.height;
      final r = 0.6 + t * 2.0;
      final offset = ((y / step).floor().isEven) ? 0.0 : step / 2;
      for (double x = step / 2 + offset; x < size.width; x += step) {
        canvas.drawCircle(Offset(x, y), r, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

/// A small boxed label, e.g. "N5 · U+4E00".
class PlateBox extends StatelessWidget {
  final String text;
  const PlateBox(this.text, {super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      color: KColors.card,
      border: Border.all(color: KColors.ink, width: 2),
    ),
    child: Text(
      text,
      style: KText.mono(size: 11, weight: FontWeight.w500, letterSpacing: 1.5),
    ),
  );
}

/// A kanji drawn heavier than the font's boldest weight: the glyph is filled
/// and also stroked with the same ink.
class BoldGlyph extends StatelessWidget {
  final String text;
  final double size;
  const BoldGlyph(this.text, this.size, {super.key});

  @override
  Widget build(BuildContext context) {
    final outline = TextStyle(
      fontFamily: KText.family,
      fontFamilyFallback: KText.fallback,
      fontSize: size,
      fontWeight: FontWeight.w700,
      height: 1,
      foreground: Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = size * 0.035
        ..strokeJoin = StrokeJoin.round
        ..color = KColors.ink,
    );
    return Stack(
      alignment: Alignment.center,
      children: [
        Text(text, style: outline),
        Text(
          text,
          style: KText.serif(size: size, weight: FontWeight.w700, height: 1),
        ),
      ],
    );
  }
}
