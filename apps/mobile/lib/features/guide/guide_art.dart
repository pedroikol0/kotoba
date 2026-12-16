import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/app_theme.dart';
import '../study/widgets/ticket.dart';

/// The small drawings that go with some notes of the guide. They are made of
/// shapes and Japanese text only, so they read the same in every language,
/// and they follow the colours of the theme.
class GuideArt extends StatelessWidget {
  const GuideArt(this.id, {super.key});

  final String id;

  /// The drawings there are.
  static const ids = {
    'route',
    'srs',
    'parts',
    'kunon',
    'vowels',
    'dakuten',
    'beats',
    'pitch',
    'lookalike',
  };

  @override
  Widget build(BuildContext context) {
    final art = switch (id) {
      'route' => const _Route(),
      'srs' => const _Srs(),
      'parts' => const _Parts(),
      'kunon' => const _KunOn(),
      'vowels' => const _Vowels(),
      'dakuten' => const _Dakuten(),
      'beats' => const _Beats(),
      'pitch' => const _Pitch(),
      'lookalike' => const _LookAlike(),
      _ => null,
    };
    if (art == null) return const SizedBox.shrink();
    return ExcludeSemantics(
      child: Directionality(
        // Kana and sounds read left to right in every language.
        textDirection: TextDirection.ltr,
        child: Padding(
          padding: const EdgeInsets.only(top: 14),
          child: Center(
            child: FittedBox(fit: BoxFit.scaleDown, child: art),
          ),
        ),
      ),
    );
  }
}

/// A square with one or a few characters.
class _Tile extends StatelessWidget {
  const _Tile(
    this.text, {
    this.filled = false,
    this.size = 52,
    this.font = 26,
    this.shadow = 3,
    this.wide = false,
  });

  final String text;
  final bool filled, wide;
  final double size, font, shadow;

  @override
  Widget build(BuildContext context) => Container(
    width: wide ? null : size,
    height: size,
    constraints: wide ? BoxConstraints(minWidth: size) : null,
    padding: wide ? const EdgeInsets.symmetric(horizontal: 12) : null,
    alignment: Alignment.center,
    decoration: framed(filled: filled, width: 2.5, shadow: shadow),
    child: Text(
      text,
      textScaler: TextScaler.noScaling,
      style: KText.serif(
        size: font,
        color: filled ? KColors.card : KColors.ink,
      ),
    ),
  );
}

/// A symbol between tiles: +, = or an arrow.
class _Sign extends StatelessWidget {
  const _Sign(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 10),
    child: Text(
      text,
      textScaler: TextScaler.noScaling,
      style: KText.mono(size: 22, weight: FontWeight.w700),
    ),
  );
}

Widget _caption(String text, {bool filled = false}) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
  decoration: BoxDecoration(
    color: filled ? KColors.ink : KColors.card,
    border: Border.all(color: KColors.ink, width: 2),
  ),
  child: Text(
    text,
    textScaler: TextScaler.noScaling,
    style: KText.mono(
      size: 11,
      weight: FontWeight.w700,
      letterSpacing: 1.5,
      color: filled ? KColors.card : KColors.ink,
    ),
  ),
);

// ── the route ───────────────────────────────────────────────────────────

/// The way through the basics, as the stops of a train line.
class _Route extends StatelessWidget {
  const _Route();

  @override
  Widget build(BuildContext context) {
    const stops = [
      (['あ'], 'ひらがな', 'hiragana'),
      (['漢', 'カ'], '漢字 + カタカナ', 'kanji + katakana'),
      (['文'], '文法', 'grammar'),
    ];
    return SizedBox(
      width: 300,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (i, stop) in stops.indexed)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(
                    width: 52,
                    child: Column(
                      children: [
                        _Tile(stop.$1.first, filled: i == 0, shadow: 0),
                        if (i < stops.length - 1)
                          Expanded(
                            child: Container(width: 4, color: KColors.ink),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: 2,
                        bottom: i < stops.length - 1 ? 22 : 0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            stop.$2,
                            textScaler: TextScaler.noScaling,
                            style: KText.serif(
                              size: 19,
                              weight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            stop.$3,
                            textScaler: TextScaler.noScaling,
                            style: KText.mono(size: 12, color: KColors.inkSoft),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ── spaced repetition ───────────────────────────────────────────────────

/// How the gaps between reviews grow.
class _Srs extends StatelessWidget {
  const _Srs();

  static const days = [1, 3, 7, 21, 60, 150];

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 300,
    height: 150,
    child: CustomPaint(painter: _SrsPainter(days)),
  );
}

class _SrsPainter extends CustomPainter {
  const _SrsPainter(this.days);

  final List<int> days;

  @override
  void paint(Canvas canvas, Size size) {
    final ink = Paint()..color = KColors.ink;
    final base = size.height - 24;
    final slot = size.width / days.length;
    final top = math.log(days.last + 1);
    for (final (i, d) in days.indexed) {
      final h = (base - 8) * math.log(d + 1) / top;
      final x = i * slot + slot * 0.15;
      final rect = Rect.fromLTWH(x, base - h, slot * 0.7, h);
      canvas.drawRect(rect.shift(const Offset(3, 3)), ink);
      canvas.drawRect(rect, Paint()..color = KColors.card);
      canvas.drawRect(
        rect,
        Paint()
          ..color = KColors.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5,
      );
      final label = TextPainter(
        text: TextSpan(
          text: '$d',
          style: KText.mono(size: 12, weight: FontWeight.w700),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      label.paint(canvas, Offset(x + slot * 0.35 - label.width / 2, base + 6));
    }
    canvas.drawRect(
      Rect.fromLTWH(0, base, size.width, 2.5),
      Paint()..color = KColors.ink,
    );
  }

  @override
  bool shouldRepaint(_SrsPainter old) => old.days != days;
}

// ── kanji parts ─────────────────────────────────────────────────────────

class _Parts extends StatelessWidget {
  const _Parts();

  @override
  Widget build(BuildContext context) {
    const rows = [('亻', '木', '休'), ('日', '月', '明'), ('田', '丁', '町')];
    return Column(
      children: [
        for (final r in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _Tile(r.$1, shadow: 0),
                const _Sign('+'),
                _Tile(r.$2, shadow: 0),
                const _Sign('='),
                _Tile(r.$3, filled: true, size: 60, font: 32),
              ],
            ),
          ),
      ],
    );
  }
}

// ── on and kun ──────────────────────────────────────────────────────────

class _KunOn extends StatelessWidget {
  const _KunOn();

  @override
  Widget build(BuildContext context) {
    const rows = [
      ('日本人', 'にほんじん', 'ON'),
      ('人', 'ひと', 'KUN'),
      ('食べる', 'たべる', 'KUN'),
    ];
    return SizedBox(
      width: 320,
      child: Column(
        children: [
          for (final r in rows)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                children: [
                  SizedBox(
                    width: 96,
                    child: _Tile(
                      r.$1,
                      wide: true,
                      size: 48,
                      font: 24,
                      shadow: 0,
                    ),
                  ),
                  const _Sign('→'),
                  Expanded(
                    child: Text(
                      r.$2,
                      textScaler: TextScaler.noScaling,
                      style: KText.serif(size: 19),
                    ),
                  ),
                  _caption(r.$3, filled: r.$3 == 'ON'),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

// ── vowels ──────────────────────────────────────────────────────────────

/// The five vowels placed by where the tongue sits: high or low, front or
/// back of the mouth.
class _Vowels extends StatelessWidget {
  const _Vowels();

  @override
  Widget build(BuildContext context) {
    const w = 300.0, h = 190.0;
    Widget at(double x, double y, String kana, String roma) => Positioned(
      left: x - 28,
      top: y - 28,
      child: Column(
        children: [
          _Tile(kana, size: 52, shadow: 0),
          Text(
            roma,
            textScaler: TextScaler.noScaling,
            style: KText.mono(size: 12, weight: FontWeight.w700),
          ),
        ],
      ),
    );
    return SizedBox(
      width: w,
      height: h,
      child: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: _MouthPainter())),
          at(34, 30, 'い', 'i'),
          at(266, 30, 'う', 'u'),
          at(78, 92, 'え', 'e'),
          at(222, 92, 'お', 'o'),
          at(150, 150, 'あ', 'a'),
        ],
      ),
    );
  }
}

class _MouthPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(34, 30)
      ..lineTo(266, 30)
      ..lineTo(150, 150)
      ..close();
    canvas.drawPath(
      path,
      Paint()
        ..color = KColors.line
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(_MouthPainter old) => false;
}

// ── dakuten ─────────────────────────────────────────────────────────────

class _Dakuten extends StatelessWidget {
  const _Dakuten();

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      _group('は', 'ha', null),
      const _Sign('→'),
      _group('ば', 'ba', '゛'),
      const _Sign('→'),
      _group('ぱ', 'pa', '゜'),
    ],
  );

  Widget _group(String kana, String roma, String? mark) => Column(
    children: [
      _Tile(kana, size: 64, font: 36, filled: mark != null, shadow: 3),
      const SizedBox(height: 6),
      Text(
        roma,
        textScaler: TextScaler.noScaling,
        style: KText.mono(size: 13, weight: FontWeight.w700),
      ),
      const SizedBox(height: 4),
      if (mark != null) _caption(mark) else const SizedBox(height: 22),
    ],
  );
}

// ── beats ───────────────────────────────────────────────────────────────

/// Each kana is one beat: a long vowel makes one more.
class _Beats extends StatelessWidget {
  const _Beats();

  @override
  Widget build(BuildContext context) {
    const rows = [
      (['お', 'ば', 'さ', 'ん'], -1),
      (['お', 'ば', 'あ', 'さ', 'ん'], 2),
    ];
    return Column(
      children: [
        for (final r in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (i, k) in r.$1.indexed)
                  Padding(
                    padding: const EdgeInsets.only(right: 6),
                    child: _Tile(
                      k,
                      size: 46,
                      font: 24,
                      shadow: 0,
                      filled: i == r.$2,
                    ),
                  ),
                const SizedBox(width: 6),
                _caption('${r.$1.length}'),
              ],
            ),
          ),
      ],
    );
  }
}

// ── pitch ───────────────────────────────────────────────────────────────

class _Pitch extends StatelessWidget {
  const _Pitch();

  @override
  Widget build(BuildContext context) => Column(
    children: [
      // The same two kana: chopsticks fall, the bridge rises.
      _row('箸', 'は', 'し', const [true, false, false]),
      const SizedBox(height: 14),
      _row('橋', 'は', 'し', const [false, true, false]),
    ],
  );

  Widget _row(String kanji, String a, String b, List<bool> high) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      _Tile(kanji, size: 52, shadow: 0),
      const SizedBox(width: 18),
      SizedBox(
        width: 168,
        height: 96,
        child: Stack(
          children: [
            Positioned.fill(child: CustomPaint(painter: _PitchPainter(high))),
            Positioned(
              left: 0,
              bottom: 0,
              child: _Tile(a, size: 44, font: 22, shadow: 0),
            ),
            Positioned(
              left: 62,
              bottom: 0,
              child: _Tile(b, size: 44, font: 22, shadow: 0),
            ),
            Positioned(
              left: 124,
              bottom: 0,
              child: Container(
                width: 44,
                height: 44,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  border: Border.all(color: KColors.line, width: 2),
                ),
                child: Text(
                  'が',
                  textScaler: TextScaler.noScaling,
                  style: KText.serif(size: 22, color: KColors.inkFaint),
                ),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

class _PitchPainter extends CustomPainter {
  const _PitchPainter(this.high);

  final List<bool> high;

  @override
  void paint(Canvas canvas, Size size) {
    final points = [
      for (final (i, h) in high.indexed) Offset(22.0 + i * 62, h ? 12 : 38),
    ];
    final line = Paint()
      ..color = KColors.ink
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;
    final path = Path()..moveTo(points.first.dx, points.first.dy);
    for (final p in points.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(path, line);
    for (final (i, p) in points.indexed) {
      canvas.drawCircle(
        p,
        7,
        Paint()..color = i == points.length - 1 ? KColors.card : KColors.ink,
      );
      if (i == points.length - 1) {
        canvas.drawCircle(p, 7, line..strokeWidth = 2.5);
      }
    }
  }

  @override
  bool shouldRepaint(_PitchPainter old) => old.high != high;
}

// ── look-alikes ─────────────────────────────────────────────────────────

class _LookAlike extends StatelessWidget {
  const _LookAlike();

  @override
  Widget build(BuildContext context) {
    const groups = ['あお', 'ぬねれめわ', 'るろ', 'うつ', 'シツ', 'ソン'];
    return SizedBox(
      width: 320,
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 14,
        runSpacing: 14,
        children: [
          for (final g in groups)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: framed(width: 2.5, shadow: 3),
              child: Text(
                g.split('').join('  '),
                textScaler: TextScaler.noScaling,
                style: KText.serif(size: 28),
              ),
            ),
        ],
      ),
    );
  }
}
