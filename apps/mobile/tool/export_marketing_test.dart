// Publicity pieces, built from the app's own widgets and the brand mark.
//
//   flutter test tool/export_marketing_test.dart
//
// Writes to <repo>/assets/marketing/ (override with EXPORT_DIR). The copy is in
// Portuguese; change the texts here for another language.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kippu/brand/brand_colors.dart';
import 'package:kippu/brand/dots.dart';
import 'package:kippu/brand/kippu_mark.dart';
import 'package:kippu/features/share/certificate.dart';
import 'package:kippu/features/study/widgets/card_parts.dart';
import 'package:kippu/features/study/widgets/ticket.dart';
import 'package:kippu/l10n/locale_controller.dart';
import 'package:kippu/theme/app_theme.dart';

import 'render.dart';

TextStyle _serif(double size, {Color? color, FontWeight? weight}) =>
    KText.serif(
      size: size,
      weight: weight ?? FontWeight.w700,
      height: 1.15,
      color: color ?? Brand.ink,
    );

TextStyle _mono(double size, {Color? color}) => KText.mono(
  size: size,
  weight: FontWeight.w700,
  letterSpacing: size * 0.14,
  color: color ?? Brand.ink,
);

Widget _dots(Dots style, {Color color = Brand.ink, double gap = 10}) =>
    Positioned.fill(
      child: CustomPaint(
        painter: DotsPainter(style, color: color, gap: gap),
      ),
    );

/// A box of paper with the hard shadow of the app.
Widget _box(Widget child, {bool filled = false, double shadow = 6}) =>
    Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: framed(filled: filled, shadow: shadow),
      child: child,
    );

/// A study card as it looks once answered.
Widget _card(String kanji, String meaning, String reading, {double s = 1}) =>
    Container(
      width: 150 * s,
      padding: EdgeInsets.symmetric(vertical: 14 * s),
      decoration: framed(shadow: 6),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(kanji, style: _serif(72 * s).copyWith(height: 1.1)),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16 * s, vertical: 6 * s),
            height: 2,
            color: Brand.ink,
          ),
          Text(meaning, style: _serif(18 * s)),
          Text(reading, style: _serif(15 * s, weight: FontWeight.w400)),
        ],
      ),
    );

/// The four answers of the app.
Widget _answers({double size = 11}) => Row(
  mainAxisSize: MainAxisSize.min,
  children: [
    for (final (i, label) in const ['ERREI', 'DIFÍCIL', 'BOM', 'FÁCIL'].indexed)
      Padding(
        padding: EdgeInsets.only(left: i == 0 ? 0 : 8),
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: size * 0.7, vertical: size),
          decoration: framed(filled: label == 'BOM', width: 2, shadow: 3),
          child: Text(
            label,
            style: _mono(size, color: label == 'BOM' ? Brand.cream : Brand.ink),
          ),
        ),
      ),
  ],
);

/// 1 · Says what the app is before saying anything clever.
Widget _post() => Padding(
  padding: const EdgeInsets.fromLTRB(28, 24, 32, 28),
  child: Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      const Center(child: KippuLogo(size: 40)),
      const SizedBox(height: 14),
      Text(
        'Aprenda kanji japonês.',
        textAlign: TextAlign.center,
        style: _serif(36),
      ),
      Text(
        'Um app de cartões, do N5 ao N1.',
        textAlign: TextAlign.center,
        style: _serif(19, weight: FontWeight.w400),
      ),
      const SizedBox(height: 18),
      Expanded(
        child: Ticket(
          shadow: 8,
          body: SizedBox(
            height: 228,
            child: Stack(
              children: [
                _dots(Dots.sun, gap: 9),
                Center(child: _card('日', 'dia, sol', 'にち', s: 0.92)),
              ],
            ),
          ),
          stub: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
            child: Column(
              children: [
                Text('Um bilhete por dia.', style: _serif(25)),
                const SizedBox(height: 10),
                const Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    Stamp('Revisão espaçada'),
                    Stamp('Funciona offline'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  ),
);

/// 2 · The app in one screen: see, answer, come back.
Widget _story() => Stack(
  children: [
    _dots(Dots.halo, gap: 12),
    Padding(
      padding: const EdgeInsets.fromLTRB(30, 40, 34, 34),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(child: _Plate(child: KippuLogo(size: 46))),
          const SizedBox(height: 26),
          _box(
            Column(
              children: [
                Text(
                  'Aprenda japonês\nno celular.',
                  textAlign: TextAlign.center,
                  style: _serif(42),
                ),
                const SizedBox(height: 6),
                Text(
                  '5 minutos por dia com cartões de kanji.',
                  textAlign: TextAlign.center,
                  style: _serif(18, weight: FontWeight.w400),
                ),
              ],
            ),
          ),
          const Spacer(),
          Center(child: _card('水', 'água', 'みず', s: 1.55)),
          const SizedBox(height: 26),
          Center(child: FittedBox(child: _answers(size: 12))),
          const Spacer(),
          for (final (n, text) in const [
            ('1', 'Veja o kanji e tente lembrar.'),
            ('2', 'Diga se acertou.'),
            ('3', 'Ele volta na hora certa.'),
          ])
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _box(
                Row(
                  children: [
                    Stamp(n, filled: true),
                    const SizedBox(width: 14),
                    Expanded(child: Text(text, style: _serif(20))),
                  ],
                ),
                shadow: 4,
              ),
            ),
        ],
      ),
    ),
  ],
);

/// Paper under a logo that sits on dots.
class _Plate extends StatelessWidget {
  const _Plate({required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => _box(child, shadow: 5);
}

/// 3 · The image a shared link shows.
Widget _linkBanner() => Row(
  children: [
    Expanded(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(40, 24, 16, 24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const KippuLogo(size: 46),
            const SizedBox(height: 24),
            Text('Aprenda kanji\njaponês.', style: _serif(40)),
            const SizedBox(height: 8),
            Text(
              'Um bilhete por dia, do N5 ao N1.',
              style: _serif(17, weight: FontWeight.w400),
            ),
          ],
        ),
      ),
    ),
    SizedBox(
      width: 230,
      height: double.infinity,
      child: ColoredBox(
        color: Brand.ink,
        child: Stack(
          children: [
            _dots(Dots.corner, color: Brand.cream, gap: 11),
            Center(
              child: Transform.rotate(
                angle: 0.07,
                child: _card('語', 'língua', 'ご'),
              ),
            ),
          ],
        ),
      ),
    ),
  ],
);

/// 4 · The feature graphic of the store: the brand and the cards, no sentence
/// it could not be read at a thumbnail.
Widget _storeFeature() => ColoredBox(
  color: Brand.ink,
  child: Stack(
    children: [
      _dots(Dots.diagonal, color: Brand.cream, gap: 11),
      Positioned.fill(
        child: Row(
          children: [
            const SizedBox(width: 22),
            Container(
              padding: const EdgeInsets.fromLTRB(22, 18, 22, 16),
              color: Brand.cream,
              child: const KippuStack(size: 100),
            ),
            Expanded(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  for (final (dx, dy, turn, k, m, r) in const [
                    (-84.0, 16.0, -0.14, '日', 'sol', 'にち'),
                    (84.0, 16.0, 0.14, '学', 'estudo', 'がく'),
                    (0.0, -6.0, 0.0, '本', 'livro', 'ほん'),
                  ])
                    Transform.translate(
                      offset: Offset(dx, dy),
                      child: Transform.rotate(
                        angle: turn,
                        child: _card(k, m, r, s: 0.9),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    ],
  ),
);

/// 5 · For people who never heard of it.
Widget _howItWorks() {
  Widget step(String n, String title, String text, Widget picture) => Ticket(
    shadow: 6,
    body: Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 2),
      child: Row(
        children: [
          Stamp(n, filled: true),
          const SizedBox(width: 14),
          Expanded(child: Text(title, style: _serif(23))),
        ],
      ),
    ),
    stub: Padding(
      padding: const EdgeInsets.fromLTRB(16, 2, 16, 12),
      child: SizedBox(
        height: 62,
        child: Row(
          children: [
            Expanded(
              child: Text(text, style: _serif(15, weight: FontWeight.w400)),
            ),
            const SizedBox(width: 14),
            SizedBox(width: 200, child: Center(child: picture)),
          ],
        ),
      ),
    ),
  );

  return Padding(
    padding: const EdgeInsets.fromLTRB(26, 22, 30, 24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Como se aprende kanji\nno Kippu',
          textAlign: TextAlign.center,
          style: _serif(31),
        ),
        const Spacer(),
        step(
          '1',
          'Veja o kanji',
          'Um cartão por vez. Tente lembrar o que ele quer dizer.',
          BoldGlyph('山', 64),
        ),
        const Spacer(),
        step(
          '2',
          'Diga se lembrou',
          'Vire o cartão e responda com um toque.',
          FittedBox(child: _answers(size: 9)),
        ),
        const Spacer(),
        step(
          '3',
          'Ele volta na hora certa',
          'O que é difícil volta logo; o que é fácil, bem depois.',
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (final d in const ['1 dia', '4 dias', '12 dias'])
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 8,
                  ),
                  decoration: framed(width: 2, shadow: 3),
                  child: Text(d, style: _mono(9)),
                ),
            ],
          ),
        ),
        const Spacer(),
        const Center(child: KippuLogo(size: 36)),
      ],
    ),
  );
}

/// 7 · Stickers on the dots.
Widget _stickers(Dots style) {
  Widget sticker(Widget child, double turns, {bool filled = false}) =>
      Transform.rotate(
        angle: turns,
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: framed(filled: filled, shadow: 6),
          child: child,
        ),
      );
  return Stack(
    children: [
      _dots(style, gap: 14),
      Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                sticker(const KippuStack(size: 118, fill: Brand.cream), -0.08),
                const KippuBadge(size: 156, ink: Brand.ink, fill: Brand.cream),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                sticker(const BoldGlyph('きっぷ', 56), 0.05),
                sticker(const BoldGlyph('合格', 56), -0.09),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                sticker(
                  Text('まいにち', style: _serif(40, color: Brand.cream)),
                  -0.04,
                  filled: true,
                ),
                sticker(const KippuLogo(size: 40), 0.08),
              ],
            ),
            sticker(Text('DIA PERDIDO É PERDOADO', style: _mono(14)), -0.03),
          ],
        ),
      ),
    ],
  );
}

/// 8 · The widget where it will live.
Widget _widgetOnHome() => Stack(
  children: [
    _dots(Dots.rise, gap: 12),
    Positioned.fill(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _box(
            Text(
              'O kanji do dia\nna sua tela inicial.',
              textAlign: TextAlign.center,
              style: _serif(30),
            ),
          ),
          const SizedBox(height: 44),
          const WidgetPicture(),
          const SizedBox(height: 34),
          const WidgetPicture(dark: true),
          const SizedBox(height: 40),
          _box(const KippuLogo(size: 36), shadow: 5),
        ],
      ),
    ),
  ],
);

/// Dots used big: a sentence on each side of the brand.
Widget _quote(Dots style, String text, {bool dark = false}) {
  final ink = dark ? Brand.cream : Brand.ink;
  final paper = dark ? Brand.ink : Brand.cream;
  return ColoredBox(
    color: paper,
    child: Stack(
      children: [
        _dots(style, color: ink, gap: 16),
        Center(
          child: Container(
            width: 390,
            padding: const EdgeInsets.fromLTRB(28, 30, 28, 24),
            decoration: BoxDecoration(
              color: paper,
              border: Border.all(color: ink, width: 4),
              boxShadow: [BoxShadow(color: ink, offset: const Offset(8, 8))],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  text,
                  textAlign: TextAlign.center,
                  style: _serif(40, color: ink),
                ),
                const SizedBox(height: 22),
                KippuMark(size: 56, ink: ink, fill: paper),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

void main() {
  final out = Platform.environment['EXPORT_DIR'] ?? '../../assets/marketing';

  setUpAll(() async {
    await loadFonts();
    kt = artTheme;
    KLocale.instance.resolved = const Locale('pt');
  });

  testWidgets('publicity pieces', (t) async {
    Future<void> piece(String name, int w, int h, Widget child) =>
        savePng(t, '$out/$name.png', w, h, child);

    await piece('01-post-o-que-e', 1080, 1080, _post());
    await piece('02-story-como-estudar', 1080, 1920, _story());
    await piece('03-imagem-de-link', 1200, 630, _linkBanner());
    await piece('04-capa-play-store', 1024, 500, _storeFeature());
    await piece('05-como-funciona', 1080, 1350, _howItWorks());
    for (final (name, shape) in const [
      ('06-certificado-instagram', CertificateShape.post),
      ('06-certificado-linkedin', CertificateShape.wide),
    ]) {
      final s = shape.size;
      await piece(
        name,
        (s.width * 2).round(),
        (s.height * 2).round(),
        Certificate(
          level: 'N5',
          score: 32,
          total: 35,
          date: DateTime(2026, 12, 13),
          dateLabel: '13/12/2026',
          name: 'Seu Nome',
          shape: shape,
        ),
      );
    }
    await piece('07-adesivos', 1080, 1080, _stickers(Dots.rise));
    await piece('07-adesivos-canto', 1080, 1080, _stickers(Dots.corner));
    await piece(
      '07-pontos-devagar',
      1080,
      1080,
      _quote(Dots.halo, 'Devagar e sempre.'),
    );
    await piece(
      '07-pontos-proxima-parada',
      1080,
      1080,
      _quote(Dots.wave, 'Próxima parada:\nN4.', dark: true),
    );
    await piece('08-widget', 1080, 1350, _widgetOnHome());
  });
}
