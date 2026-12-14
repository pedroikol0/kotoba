import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../brand/kippu_mark.dart';
import 'moment.dart';

/// The picture of a celebration, drawn on a fixed canvas the page scales to
/// fit. [t] runs from 0 to 1 as it arrives; [idle] breathes afterwards.
class CelebrationArt extends StatelessWidget {
  const CelebrationArt({
    super.key,
    required this.look,
    required this.moment,
    required this.t,
    required this.idle,
    required this.ink,
    required this.paper,
  });

  static const size = Size(360, 400);

  final Celebration look;
  final Moment moment;
  final double t, idle;
  final Color ink, paper;

  /// The part of the arrival between [from] and [to], eased.
  double _at(double from, double to, [Curve curve = Curves.easeOutBack]) =>
      curve.transform(((t - from) / (to - from)).clamp(0.0, 1.0));

  TextStyle _serif(double s, {Color? color}) => TextStyle(
    fontFamily: 'ShipporiMincho',
    fontFamilyFallback: const ['KanaDigital', 'serif'],
    fontSize: s,
    fontWeight: FontWeight.w700,
    height: 1.12,
    color: color ?? ink,
  );

  TextStyle _kana(double s, {Color? color}) => TextStyle(
    fontFamily: 'KanaDigital',
    fontFamilyFallback: const ['ShipporiMincho', 'sans-serif'],
    fontSize: s,
    fontWeight: FontWeight.w700,
    height: 1.1,
    color: color ?? ink,
  );

  /// A box of the brand: outline and hard shadow.
  Widget _box(
    Widget child, {
    bool filled = false,
    EdgeInsets padding = const EdgeInsets.all(14),
    double shadow = 6,
    double? width,
  }) => Container(
    width: width,
    padding: padding,
    decoration: BoxDecoration(
      color: filled ? ink : paper,
      border: Border.all(color: ink, width: 3),
      boxShadow: [BoxShadow(color: ink, offset: Offset(shadow, shadow))],
    ),
    child: child,
  );

  /// Puts [child] with its middle at ([x], [y]).
  Widget _place(
    double x,
    double y,
    Widget child, {
    double scale = 1,
    double turn = 0,
    double opacity = 1,
  }) => Positioned(
    left: x - 220,
    top: y - 220,
    width: 440,
    height: 440,
    child: Opacity(
      opacity: opacity.clamp(0.0, 1.0),
      child: Center(
        child: Transform.rotate(
          angle: turn,
          child: Transform.scale(scale: math.max(0, scale), child: child),
        ),
      ),
    ),
  );

  /// A small drift, different for each [seed].
  double _sway(int seed, [double by = 4]) =>
      math.sin((idle + seed * 0.23) * math.pi * 2) * by * (t < 1 ? 0 : 1);

  @override
  Widget build(BuildContext context) => SizedBox.fromSize(
    size: size,
    child: Stack(
      clipBehavior: Clip.none,
      children: switch (look) {
        Celebration.stickers => _stickers(),
        Celebration.quote || Celebration.night => _quote(),
        Celebration.stamp => _stamp(),
        Celebration.punch => _punch(),
        Celebration.board => _board(),
        Celebration.rain => _rain(),
        Celebration.train => _train(),
        Celebration.sunrise => _sunrise(),
      },
    ),
  );

  List<Widget> _stickers() {
    Widget sticker(
      int i,
      double x,
      double y,
      double turn,
      Widget child, {
      bool filled = false,
    }) {
      final p = _at(0.12 + i * 0.09, 0.55 + i * 0.09);
      // Each one flies in from its own side of the screen.
      final from = Offset(x - 180, y - 200) * 2.2;
      return _place(
        x + from.dx * (1 - p),
        y + from.dy * (1 - p) + _sway(i),
        _box(child, filled: filled),
        turn: turn + (1 - p) * (i.isEven ? 1.4 : -1.4),
        scale: 0.6 + 0.4 * p,
        opacity: p * 3,
      );
    }

    return [
      sticker(0, 82, 58, -0.12, Text(moment.cheer, style: _kana(28))),
      sticker(1, 306, 70, 0.11, Text(moment.glyph, style: _serif(40))),
      sticker(
        2,
        76,
        340,
        0.08,
        Text('まいにち', style: _kana(22, color: paper)),
        filled: true,
      ),
      sticker(3, 298, 346, -0.1, KippuLogo(size: 30, ink: ink, fill: paper)),
      _place(
        180,
        196 + _sway(5, 3),
        _box(
          KippuStack(size: 124, ink: ink, fill: paper),
          padding: const EdgeInsets.fromLTRB(22, 16, 22, 14),
          shadow: 8,
        ),
        scale: _at(0, 0.5, Curves.elasticOut),
        turn: -0.03,
      ),
    ];
  }

  List<Widget> _quote() => [
    _place(
      180,
      200 + _sway(1, 3),
      _box(
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(moment.cheer, style: _kana(52)),
            ),
            const SizedBox(height: 10),
            Text(moment.title, textAlign: TextAlign.center, style: _serif(28)),
            const SizedBox(height: 18),
            Transform.scale(
              scale: _at(0.45, 0.9, Curves.elasticOut),
              child: KippuMark(size: 74, ink: ink, fill: paper),
            ),
          ],
        ),
        width: 316,
        padding: const EdgeInsets.fromLTRB(20, 30, 20, 24),
        shadow: 8,
      ),
      scale: _at(0.08, 0.6),
      turn: (1 - _at(0.08, 0.6)) * -0.25,
    ),
  ];

  List<Widget> _stamp() {
    // Held high, then slammed down at 0.45.
    final fall = _at(0.2, 0.45, Curves.easeInCubic);
    final ring = _at(0.45, 0.85, Curves.easeOutCubic);
    final shake = t > 0.45 && t < 0.62
        ? math.sin(t * 190) * 7 * (0.62 - t) / 0.17
        : 0.0;
    return [
      _place(
        180 + shake,
        200,
        _box(const SizedBox(width: 250, height: 270), shadow: 9),
        scale: _at(0, 0.25),
      ),
      if (ring > 0 && ring < 1)
        _place(
          180,
          180,
          Container(
            width: 200,
            height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: ink, width: 6 * (1 - ring)),
            ),
          ),
          scale: 1 + ring * 0.9,
        ),
      _place(
        180 + shake,
        180,
        Container(
          width: 190,
          height: 190,
          alignment: Alignment.center,
          decoration: BoxDecoration(color: ink, shape: BoxShape.circle),
          child: Container(
            width: 168,
            height: 168,
            alignment: Alignment.center,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: paper, width: 3),
            ),
            child: FittedBox(
              child: Text(moment.glyph, style: _serif(96, color: paper)),
            ),
          ),
        ),
        scale: 3 - 2 * fall,
        turn: -0.22 * fall,
        opacity: fall * 2,
      ),
      _place(
        180 + shake,
        308,
        Text(moment.cheer, style: _kana(28)),
        opacity: _at(0.5, 0.7, Curves.easeOut),
      ),
    ];
  }

  List<Widget> _punch() {
    final rise = _at(0, 0.4);
    final punch = _at(0.45, 0.55, Curves.easeInCubic);
    final tear = _at(0.6, 1, Curves.easeInOutCubic);
    final fly = _at(0.5, 0.9, Curves.easeOut);
    final body = _box(
      SizedBox(
        width: 250,
        height: 190,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(moment.glyph, style: _serif(100)),
              ),
            ),
            Positioned(
              left: 0,
              top: 0,
              child: KippuMark(size: 40, solid: true, ink: ink, fill: paper),
            ),
            // The hole the inspector leaves.
            Positioned(
              right: 4,
              top: 4,
              child: Transform.scale(
                scale: punch,
                child: Container(
                  width: 30,
                  height: 30,
                  decoration: BoxDecoration(color: ink, shape: BoxShape.circle),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    return [
      _place(180, 150 + (1 - rise) * 420, body, turn: -0.04 * tear),
      // The stub comes away and settles below, a little crooked.
      _place(
        180 + 22 * tear,
        292 + 40 * tear + (1 - rise) * 420 + _sway(2),
        _box(
          SizedBox(
            width: 250,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(moment.cheer, style: _kana(28)),
                const SizedBox(height: 4),
                Text('きっぷ', style: _kana(13)),
              ],
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        ),
        turn: 0.13 * tear,
      ),
      // Chads flying out of the punch.
      if (punch > 0)
        for (var i = 0; i < 9; i++)
          _place(
            288 + math.cos(i * 0.7 - 2) * 90 * fly,
            72 +
                math.sin(i * 0.7 - 2) * 70 * fly +
                140 * _at(0.6, 1, Curves.easeIn),
            Container(
              width: 7 + (i % 3) * 3,
              height: 7 + (i % 3) * 3,
              decoration: BoxDecoration(color: ink, shape: BoxShape.circle),
            ),
            opacity: 1 - _at(0.8, 1, Curves.linear),
          ),
    ];
  }

  List<Widget> _board() {
    const noise = 'あいうえおかきくけこさしすせそたちつてと';
    final letters = moment.cheer.characters.toList();
    Widget flap(int i) {
      final done = 0.35 + i * 0.12;
      final settled = t >= done;
      // Flips through other kana until its turn to stop.
      final shown = settled
          ? letters[i]
          : noise[(t * 34 + i * 7).floor() % noise.length];
      final flip = settled ? 1.0 : (t * 17 % 1 - 0.5).abs() * 1.4 + 0.3;
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 3),
        child: Transform.scale(
          scaleY: flip.clamp(0.0, 1.0),
          child: Container(
            width: 58,
            height: 82,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: paper,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Text(shown, style: _kana(40)),
                Container(height: 2, color: ink.withValues(alpha: 0.35)),
              ],
            ),
          ),
        ),
      );
    }

    return [
      _place(
        180,
        170,
        _box(
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('つぎの えき · NEXT', style: _kana(13, color: paper)),
              const SizedBox(height: 14),
              FittedBox(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  textDirection: TextDirection.ltr,
                  children: [for (var i = 0; i < letters.length; i++) flap(i)],
                ),
              ),
            ],
          ),
          filled: true,
          width: 330,
          shadow: 8,
        ),
        scale: _at(0, 0.3),
      ),
      _place(
        180,
        318 + _sway(3),
        _box(KippuLogo(size: 36, ink: ink, fill: paper)),
        scale: _at(0.75, 1, Curves.elasticOut),
      ),
    ];
  }

  List<Widget> _rain() {
    const kana = 'あいうえおアイウエオきっぷツ日本語学';
    final random = math.Random(7);
    Widget drop(int i) {
      final x = 18 + random.nextDouble() * 324;
      final rest = 30 + random.nextDouble() * 350;
      final delay = random.nextDouble() * 0.45;
      final turn = random.nextDouble() * 1.2 - 0.6;
      final p = _at(delay, delay + 0.55, Curves.bounceOut);
      // Those that would cover the middle stay faint.
      final middle = (x - 180).abs() < 130 && (rest - 200).abs() < 90;
      return _place(
        x,
        -80 + (rest + 80) * p + _sway(i, 3),
        _box(
          Text(
            kana[i % kana.length],
            style: _kana(20, color: i % 4 == 0 ? paper : ink),
          ),
          filled: i % 4 == 0,
          padding: const EdgeInsets.all(7),
          shadow: 3,
        ),
        turn: turn * (2 - p),
        opacity: middle ? 0.2 : 1,
      );
    }

    return [
      for (var i = 0; i < 22; i++) drop(i),
      _place(
        180,
        200,
        _box(
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(moment.cheer, style: _kana(48)),
          ),
          width: 240,
          padding: const EdgeInsets.all(20),
          shadow: 8,
        ),
        scale: _at(0.35, 0.8, Curves.elasticOut),
      ),
    ];
  }

  List<Widget> _train() {
    final arrive = _at(0, 0.75, Curves.easeOutCubic);
    // The brakes rock the wagons once.
    final rock = t > 0.7 && t < 1
        ? math.sin((t - 0.7) * 30) * 5 * (1 - t) / 0.3
        : 0.0;
    Widget wagon(String text, {bool engine = false}) => Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _box(
          SizedBox(
            width: engine ? 70 : 62,
            height: 62,
            child: Center(
              child: engine
                  ? KippuMark(size: 54, ink: paper, fill: ink)
                  : FittedBox(child: Text(text, style: _kana(34))),
            ),
          ),
          filled: engine,
          padding: const EdgeInsets.all(8),
          shadow: 4,
        ),
        const SizedBox(height: 7),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < 2; i++)
              Container(
                width: 18,
                height: 18,
                margin: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(color: ink, shape: BoxShape.circle),
              ),
          ],
        ),
      ],
    );
    final cheer = moment.cheer.characters.toList();
    final half = (cheer.length + 1) ~/ 2;
    return [
      _place(
        180,
        96,
        _box(
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(moment.glyph, style: _serif(76)),
          ),
          width: 170,
        ),
        scale: _at(0.6, 0.95, Curves.elasticOut),
      ),
      _place(
        180 + (1 - arrive) * 460 + rock,
        262,
        Row(
          mainAxisSize: MainAxisSize.min,
          textDirection: TextDirection.ltr,
          children: [
            wagon('', engine: true),
            const SizedBox(width: 10),
            wagon(cheer.take(half).join()),
            const SizedBox(width: 10),
            wagon(cheer.skip(half).join()),
          ],
        ),
      ),
      // The rail.
      _place(180, 318, Container(width: 380, height: 4, color: ink)),
      for (var i = 0; i < 12; i++)
        _place(14 + i * 30.0, 328, Container(width: 12, height: 8, color: ink)),
    ];
  }

  List<Widget> _sunrise() {
    final up = _at(0.05, 0.7, Curves.easeOutCubic);
    final turn = idle * math.pi / 4 + up * 0.5;
    return [
      for (var i = 0; i < 16; i++)
        _place(
          180 + math.cos(i * math.pi / 8 + turn) * (96 + 66 * up),
          190 + math.sin(i * math.pi / 8 + turn) * (96 + 66 * up),
          Container(width: 40, height: i.isEven ? 9 : 5, color: ink),
          turn: i * math.pi / 8 + turn,
          scale: _at(0.3 + i * 0.015, 0.7 + i * 0.015),
        ),
      _place(
        180,
        190 + (1 - up) * 300 + _sway(1, 3),
        Container(
          width: 208,
          height: 208,
          alignment: Alignment.center,
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: paper,
            shape: BoxShape.circle,
            border: Border.all(color: ink, width: 7),
          ),
          child: FittedBox(child: Text(moment.glyph, style: _serif(110))),
        ),
      ),
      _place(
        180,
        374,
        _box(
          Text(moment.cheer, style: _kana(24)),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
          shadow: 4,
        ),
        scale: _at(0.65, 1, Curves.elasticOut),
      ),
    ];
  }
}
