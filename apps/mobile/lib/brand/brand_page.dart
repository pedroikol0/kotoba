import 'package:flutter/material.dart';
import 'package:kippu_srs/kippu_srs.dart';
import '../theme/app_theme.dart';
import '../features/study/models/kanji.dart';
import '../features/study/widgets/card_parts.dart';
import '../features/study/widgets/flashcard.dart';
import '../features/study/widgets/ticket.dart';
import '../features/celebrate/celebration_page.dart';
import '../features/celebrate/moment.dart';
import 'brand_colors.dart';
import 'dots.dart';
import 'kippu_mark.dart';
import '../theme/motion.dart';

/// Kippu's visual kit on one page: the pieces to take screenshots of for
/// art, and the reference to build new screens from. Everything here is the
/// real widget used by the app, so it can never drift from it.
class BrandPage extends StatelessWidget {
  const BrandPage({super.key});

  static final _sample = Kanji(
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

  /// Sample moments, a different kind for each look in turn.
  static Moment _moment(int i) => [
    Moment.review(24),
    Moment.streak(30),
    Moment.record('01:42'),
    Moment.exam('N5'),
    Moment.quiz('Time'),
    Moment.challenge('02:10'),
  ][i % 6];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('BRAND', style: KText.label(color: KColors.ink)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 48),
          children: [
            const _Section('LOGO'),
            const _Frame(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: KippuStack(size: 120),
              ),
            ),
            const SizedBox(height: 14),
            const _Frame(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: KippuLogo(size: 56),
              ),
            ),
            const SizedBox(height: 14),
            const Row(
              children: [
                Expanded(
                  child: _Frame(
                    color: Brand.ink,
                    child: KippuMark(
                      size: 88,
                      ink: Brand.cream,
                      fill: Brand.ink,
                    ),
                  ),
                ),
                SizedBox(width: 14),
                Expanded(
                  child: _Frame(
                    color: Brand.cream,
                    child: KippuMark(
                      size: 88,
                      ink: Brand.ink,
                      fill: Brand.cream,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            _Frame(
              child: Wrap(
                spacing: 24,
                runSpacing: 16,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: const [
                  KippuMark(size: 40),
                  KippuMark(size: 32, solid: true),
                  KippuMark(size: 16, solid: true),
                  KippuBadge(size: 72),
                ],
              ),
            ),
            const _Note(
              'The main signature is ツ over きっぷ; the line with Kippu is for narrow strips, the badge for profile pictures. ツ is the small tsu of きっぷ, ticket. Outline and shadow from 40 px up; below that, the solid ツ. Never stretch, tilt or recolour it. PNG files live in assets/ in the repo.',
            ),

            const _Section('DOTS'),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final style in Dots.values)
                  Column(
                    children: [
                      Container(
                        width: 96,
                        height: 96,
                        padding: const EdgeInsets.all(cardFrameWidth),
                        decoration: framed(width: 2, shadow: 3),
                        child: CustomPaint(
                          painter: DotsPainter(style, color: KColors.ink),
                        ),
                      ),
                      const SizedBox(height: 8),
                      _Label(style.name.toUpperCase()),
                    ],
                  ),
              ],
            ),
            const _Note(
              'Always behind a solid box, never behind running text. PNG files in assets/patterns/.',
            ),

            const _Section('CELEBRATIONS'),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final (i, look) in Celebration.values.indexed)
                  Pressable(
                    onTap: () => showCelebration(context, _moment(i), look),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: framed(width: 2.5, shadow: 4),
                      child: Text(
                        look.name.toUpperCase(),
                        style: KText.mono(size: 12, weight: FontWeight.w700),
                      ),
                    ),
                  ),
              ],
            ),
            const _Note(
              'Tap one to play it. In the app they take turns at each milestone.',
            ),

            const _Section('COLOUR'),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                _Swatch('paper', KColors.paper),
                _Swatch('ink', KColors.ink),
                _Swatch('ink soft', KColors.inkSoft),
                _Swatch('ink faint', KColors.inkFaint),
                _Swatch('line', KColors.line),
                for (final l in ['N5', 'N4', 'N3', 'N2', 'N1'])
                  _Swatch(l, KColors.level(l)),
              ],
            ),
            const _Note(
              'Black and white only. JLPT levels are told apart by a grey ramp, N5 lightest.',
            ),

            const _Section('TYPE'),
            _Frame(
              align: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ONE',
                    style: KText.serif(
                      size: 46,
                      weight: FontWeight.w700,
                      height: 1,
                      letterSpacing: -1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Shippori Mincho · titles and readings',
                    style: KText.serif(
                      size: 16,
                      color: KColors.inkSoft,
                      style: FontStyle.italic,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    'N5 · U+4E00  /  TAP TO REVEAL',
                    style: KText.mono(size: 13, letterSpacing: 2),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'IBM Plex Mono · labels, numbers, technical detail',
                    style: KText.serif(size: 14, color: KColors.inkSoft),
                  ),
                ],
              ),
            ),

            const _Section('CARD PARTS'),
            const _Label('Bold glyph'),
            _Frame(child: Center(child: BoldGlyph('合', 120))),
            const _Label('Halftone band'),
            const _Frame(
              pad: 0,
              child: SizedBox(
                width: double.infinity,
                height: 100,
                child: HalftoneBand(),
              ),
            ),
            const _Label('Perforation: shared by the front and the back'),
            Container(
              clipBehavior: Clip.hardEdge,
              decoration: BoxDecoration(
                color: KColors.card,
                border: Border.all(color: KColors.ink, width: cardFrameWidth),
              ),
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: const PerforationLine(),
            ),
            const _Label('Plates and stickers'),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                const PlateBox('N5 · U+4E00'),
                const PlateBox('1 STROKE'),
                KSticker('NEW', color: KColors.card),
                KSticker('LEARNING', color: KColors.level('N4')),
                KSticker('REVIEW', color: KColors.level('N2')),
              ],
            ),
            const _Label('Answer buttons'),
            Row(
              children: [
                for (final (i, (name, time)) in const [
                  ('AGAIN', '10m'),
                  ('HARD', '1d'),
                  ('GOOD', '4d'),
                  ('EASY', '14d'),
                ].indexed) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(child: _AnswerSample(name, time, dark: i == 0)),
                ],
              ],
            ),
            const _Label('Section label'),
            const KSectionLabel('SHELVES'),

            const _Section('THE CARD'),
            const _Note('Tap to flip. Same perforation on both sides.'),
            const SizedBox(height: 14),
            Center(
              child: SizedBox(
                height: 600,
                child: Flashcard(
                  kanji: _sample,
                  phaseLabel: 'New',
                  previews: const {
                    Rating.again: '10m',
                    Rating.hard: '1d',
                    Rating.good: '4d',
                    Rating.easy: '14d',
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String text;
  const _Section(this.text);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 34, bottom: 16),
    child: KSectionLabel(text),
  );
}

class _Label extends StatelessWidget {
  final String text;
  const _Label(this.text);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 18, bottom: 8),
    child: Text(text.toUpperCase(), style: KText.label()),
  );
}

class _Note extends StatelessWidget {
  final String text;
  const _Note(this.text);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Text(
      text,
      style: KText.serif(
        size: 14,
        color: KColors.inkSoft,
        style: FontStyle.italic,
      ),
    ),
  );
}

/// A bordered stage that shows one asset on its own, ready to crop.
class _Frame extends StatelessWidget {
  final Widget child;

  /// A fixed background, for art that does not follow the theme.
  final Color? color;
  final double pad;
  final Alignment align;
  const _Frame({
    required this.child,
    this.color,
    this.pad = 24,
    this.align = Alignment.center,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.all(pad),
    alignment: align,
    decoration: BoxDecoration(
      color: color ?? KColors.card,
      border: Border.all(color: KColors.ink, width: 2),
    ),
    child: child,
  );
}

class _Swatch extends StatelessWidget {
  final String name;
  final Color color;
  const _Swatch(this.name, this.color);

  @override
  Widget build(BuildContext context) {
    final hex =
        '#${(color.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';
    return SizedBox(
      width: 96,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 56,
            decoration: BoxDecoration(
              color: color,
              border: Border.all(color: KColors.ink, width: 2),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            name.toUpperCase(),
            style: KText.mono(size: 10, letterSpacing: 1),
          ),
          Text(hex, style: KText.mono(size: 10, color: KColors.inkSoft)),
        ],
      ),
    );
  }
}

class _AnswerSample extends StatelessWidget {
  final String label, time;
  final bool dark;
  const _AnswerSample(this.label, this.time, {required this.dark});

  @override
  Widget build(BuildContext context) {
    final fg = dark ? KColors.card : KColors.ink;
    return Container(
      // Grows with larger text instead of cutting it.
      constraints: const BoxConstraints(minHeight: 60),
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 6),
      decoration: BoxDecoration(
        color: dark ? KColors.ink : KColors.card,
        border: Border.all(color: KColors.ink, width: 3),
        boxShadow: [BoxShadow(color: KColors.ink, offset: const Offset(3, 3))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              label,
              style: KText.mono(
                size: 11,
                weight: FontWeight.w700,
                letterSpacing: 2,
                color: fg,
              ),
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
  }
}
