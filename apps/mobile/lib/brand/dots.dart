import 'dart:math' as math;

import 'package:flutter/material.dart';

/// The ways the brand lays its dot pattern.
enum Dots {
  /// Grows towards the bottom, as on the home card.
  rise,

  /// Grows from the top downwards.
  fall,

  /// Grows from the top right corner.
  corner,

  /// A halo: small in the middle, large at the edges.
  halo,

  /// The other way round: large in the middle.
  sun,

  /// Grows along the diagonal.
  diagonal,

  /// Waves across the page.
  wave,

  /// The same size everywhere, a quiet texture.
  even,
}

/// Halftone dots on a transparent background.
class DotsPainter extends CustomPainter {
  const DotsPainter(
    this.style, {
    required this.color,
    this.gap = 8,
    this.amount = 1,
    this.phase = 0,
  });

  final Dots style;
  final Color color;

  /// Distance between dots; the largest dot is a little over half of it.
  final double gap;

  /// How grown the dots are, for animating them in.
  final double amount;

  /// Moves the waves, from 0 to 1 and around again.
  final double phase;

  /// How big the dot at [p] is, from 0 to 1.
  double _size(Offset p, Size s) {
    final x = p.dx / s.width, y = p.dy / s.height;
    // Distance from the middle, 1 at the corners.
    final r = Offset(x - 0.5, y - 0.5).distance / math.sqrt1_2;
    return switch (style) {
      Dots.rise => y,
      Dots.fall => 1 - y,
      Dots.corner => 1 - Offset(1 - x, y).distance,
      Dots.halo => r * r,
      Dots.sun => 1 - r,
      Dots.diagonal => (x + y) / 2,
      Dots.wave => 0.5 + 0.45 * math.sin((x * 2 + y * 3 + phase * 2) * math.pi),
      Dots.even => 0.45,
    };
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.clipRect(Offset.zero & size);
    final paint = Paint()..color = color;
    var odd = false;
    for (var y = gap / 2; y < size.height + gap; y += gap * 0.87) {
      for (var x = odd ? gap : gap / 2; x < size.width + gap; x += gap) {
        final p = Offset(x, y);
        final radius = gap * 0.42 * amount * _size(p, size).clamp(0.0, 1.0);
        if (radius > 0.25) canvas.drawCircle(p, radius, paint);
      }
      odd = !odd;
    }
  }

  @override
  bool shouldRepaint(DotsPainter old) =>
      old.style != style ||
      old.color != color ||
      old.gap != gap ||
      old.amount != amount ||
      old.phase != phase;
}
