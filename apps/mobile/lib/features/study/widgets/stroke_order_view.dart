import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import '../../../l10n/locale_controller.dart';
import 'package:path_drawing/path_drawing.dart';
import '../../../theme/app_theme.dart';
import '../../../theme/motion.dart';

/// Draws a kanji stroke by stroke from KanjiVG path data (109x109 canvas).
/// Plays once when shown; the replay button runs it again.
class StrokeOrderView extends StatefulWidget {
  final List<String> paths;
  final double size;

  const StrokeOrderView({super.key, required this.paths, this.size = 240});

  @override
  State<StrokeOrderView> createState() => _StrokeOrderViewState();
}

class _StrokeOrderViewState extends State<StrokeOrderView>
    with SingleTickerProviderStateMixin {
  late List<Path> _strokes;
  late final AnimationController _anim;

  @override
  void initState() {
    super.initState();
    _strokes = widget.paths.map(parseSvgPathData).toList();
    _anim = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 650 * _strokes.length + 300),
    )..forward();
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: widget.size,
          height: widget.size,
          child: AnimatedBuilder(
            animation: _anim,
            builder: (context, _) =>
                CustomPaint(painter: _StrokePainter(_strokes, _anim.value)),
          ),
        ),
        const SizedBox(height: 12),
        Pressable(
          onTap: () => _anim.forward(from: 0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: paperDecoration(radius: 20, shadowOffset: 2),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.replay, size: 16, color: KColors.ink),
                const SizedBox(width: 6),
                Text(
                  tr.replay.toUpperCase(),
                  style: KText.label(color: KColors.ink, size: 10.5),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StrokePainter extends CustomPainter {
  final List<Path> strokes;
  final double t; // 0..1 over the whole animation

  _StrokePainter(this.strokes, this.t);

  static const _canvas = 109.0;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.width / _canvas;
    canvas.save();
    canvas.scale(scale);

    _paintGuide(canvas);

    final n = strokes.length;
    final ghost = Paint()
      ..color = KColors.line
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final ink = Paint.from(ghost)..color = KColors.ink;
    final active = Paint.from(ghost)..color = KColors.inkFaint;

    // faint outline of the whole character
    for (final s in strokes) {
      canvas.drawPath(s, ghost);
    }

    for (var i = 0; i < n; i++) {
      final p = (t * n - i).clamp(0.0, 1.0);
      if (p <= 0) continue;
      final path = _partial(strokes[i], p);
      canvas.drawPath(path, p < 1 ? active : ink);
      _paintNumber(canvas, strokes[i], i + 1);
    }
    canvas.restore();
  }

  Path _partial(Path full, double fraction) {
    if (fraction >= 1) return full;
    final out = Path();
    final metrics = full.computeMetrics().toList();
    var remaining = metrics.fold<double>(0, (a, m) => a + m.length) * fraction;
    for (final m in metrics) {
      if (remaining <= 0) break;
      out.addPath(m.extractPath(0, remaining.clamp(0, m.length)), Offset.zero);
      remaining -= m.length;
    }
    return out;
  }

  void _paintNumber(Canvas canvas, Path stroke, int number) {
    final metrics = stroke.computeMetrics().toList();
    if (metrics.isEmpty) return;
    final start = metrics.first.getTangentForOffset(0)?.position;
    if (start == null) return;
    final tp = TextPainter(
      text: TextSpan(
        text: '$number',
        style: TextStyle(
          fontSize: 7,
          fontWeight: FontWeight.w700,
          color: KColors.inkSoft,
        ),
      ),
      textDirection: ui.TextDirection.ltr,
    )..layout();
    tp.paint(canvas, start + const Offset(-6, -6));
  }

  void _paintGuide(Canvas canvas) {
    final guide = Paint()
      ..color = KColors.line
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.6;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(0, 0, _canvas, _canvas),
        const Radius.circular(3),
      ),
      guide,
    );
    const mid = _canvas / 2;
    for (double d = 0; d < _canvas; d += 5) {
      canvas.drawLine(
        Offset(d, mid),
        Offset((d + 2.5).clamp(0, _canvas), mid),
        guide,
      );
      canvas.drawLine(
        Offset(mid, d),
        Offset(mid, (d + 2.5).clamp(0, _canvas)),
        guide,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _StrokePainter old) => old.t != t;
}
