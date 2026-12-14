import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../brand/brand_colors.dart';
import '../../brand/dots.dart';
import '../../brand/kippu_mark.dart';
import '../../l10n/locale_controller.dart';

/// The shapes a certificate is made in, at half their size in pixels.
enum CertificateShape {
  /// 1080 × 1350, the tall post of Instagram.
  post(Size(540, 675)),

  /// 1200 × 627, the link image of LinkedIn.
  wide(Size(600, 313.5));

  const CertificateShape(this.size);
  final Size size;
}

/// The certificate of a passed level exam. Always ink on the warm paper of the
/// brand, whatever the theme of the app, since it leaves the app.
class Certificate extends StatelessWidget {
  const Certificate({
    super.key,
    required this.level,
    required this.score,
    required this.total,
    required this.date,
    required this.dateLabel,
    this.name = '',
    this.shape = CertificateShape.post,
  });

  final String level;
  final int score, total;
  final DateTime date;

  /// [date] written the way the reader's language writes it.
  final String dateLabel;
  final String name;
  final CertificateShape shape;

  String get serial =>
      'KP-$level-${date.year}${_two(date.month)}${_two(date.day)}';

  static String _two(int n) => '$n'.padLeft(2, '0');

  static TextStyle _serif(double size, {FontWeight weight = FontWeight.w700}) =>
      TextStyle(
        fontFamily: 'ShipporiMincho',
        fontFamilyFallback: const ['KanaDigital', 'serif'],
        fontSize: size,
        fontWeight: weight,
        height: 1.15,
        color: Brand.ink,
      );

  static TextStyle _mono(double size) => TextStyle(
    fontFamily: 'PlexMono',
    fontFamilyFallback: const ['ShipporiMincho', 'monospace'],
    fontSize: size,
    fontWeight: FontWeight.w700,
    letterSpacing: KLocale.instance.spaced ? size * 0.2 : 0,
    color: Brand.ink,
  );

  @override
  Widget build(BuildContext context) => SizedBox.fromSize(
    size: shape.size,
    child: MediaQuery.withNoTextScaling(
      child: ColoredBox(
        color: Brand.cream,
        child: Stack(
          children: [
            const Positioned.fill(
              child: CustomPaint(
                painter: DotsPainter(Dots.halo, color: Brand.ink, gap: 11),
              ),
            ),
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: Brand.cream,
                    border: Border.all(color: Brand.ink, width: 5),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        border: Border.all(color: Brand.ink, width: 1.5),
                      ),
                      child: shape == CertificateShape.post ? _post() : _wide(),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _post() => Padding(
    padding: const EdgeInsets.fromLTRB(28, 26, 28, 20),
    child: Column(
      children: [
        const KippuStack(size: 68, ink: Brand.ink, fill: Brand.cream),
        const SizedBox(height: 20),
        _title(),
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(width: 440, child: _body(levelSize: 118)),
          ),
        ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(child: _footer()),
            const SizedBox(width: 14),
            _seal(92),
          ],
        ),
      ],
    ),
  );

  Widget _wide() => Padding(
    padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
    child: Row(
      children: [
        SizedBox(
          width: 130,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const KippuStack(size: 60, ink: Brand.ink, fill: Brand.cream),
              _seal(84),
            ],
          ),
        ),
        const SizedBox(width: 14),
        Container(width: 1.5, color: Brand.ink),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            children: [
              _title(),
              Expanded(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: SizedBox(width: 380, child: _body(levelSize: 62)),
                ),
              ),
              _footer(),
            ],
          ),
        ),
      ],
    ),
  );

  Widget _title() => FittedBox(
    fit: BoxFit.scaleDown,
    child: Text(
      'KIPPU · ${tr.certificate.toUpperCase()}',
      style: _mono(shape == CertificateShape.post ? 16 : 13),
    ),
  );

  Widget _body({required double levelSize}) => Column(
    mainAxisSize: MainAxisSize.min,
    children: [
      if (name.trim().isNotEmpty) ...[
        Text(
          tr.certThisIs,
          textAlign: TextAlign.center,
          style: _serif(16, weight: FontWeight.w400),
        ),
        const SizedBox(height: 8),
        FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(name.trim(), maxLines: 1, style: _serif(38)),
        ),
        Container(height: 2, color: Brand.ink),
        const SizedBox(height: 10),
      ],
      Text(
        tr.certFor,
        textAlign: TextAlign.center,
        style: _serif(17, weight: FontWeight.w400),
      ),
      Text(
        level,
        textDirection: TextDirection.ltr,
        style: _serif(levelSize).copyWith(height: 1.05),
      ),
      Text(
        tr.certScore(score, total),
        textAlign: TextAlign.center,
        style: _serif(17, weight: FontWeight.w500),
      ),
    ],
  );

  Widget _footer() => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text('$dateLabel  ·  $serial', style: _mono(9)),
      const SizedBox(height: 5),
      Text(tr.certDisclaimer, style: _serif(10.5, weight: FontWeight.w400)),
    ],
  );

  /// 合格, "passed", as a stamp pressed by hand.
  Widget _seal(double size) => Transform.rotate(
    angle: -math.pi / 16,
    child: Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(color: Brand.ink, shape: BoxShape.circle),
      child: Container(
        width: size * 0.88,
        height: size * 0.88,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Brand.cream, width: 1.5),
        ),
        child: Text(
          '合格',
          textDirection: TextDirection.ltr,
          style: _serif(size * 0.3).copyWith(color: Brand.cream),
        ),
      ),
    ),
  );
}
