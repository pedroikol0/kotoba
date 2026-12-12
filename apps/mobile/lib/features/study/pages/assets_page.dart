import 'package:flutter/material.dart';
import 'package:kotoba_srs/kotoba_srs.dart';
import '../../../theme/app_theme.dart';
import '../models/kanji.dart';
import '../widgets/card_parts.dart';
import '../widgets/flashcard.dart';
import '../widgets/kotoba_logo.dart';

/// Kotoba's visual kit on one page: the pieces to take screenshots of for
/// art, and the reference to build new screens from. Everything here is the
/// real widget used by the app, so it can never drift from it.
class AssetsPage extends StatelessWidget {
  const AssetsPage({super.key});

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('ASSETS', style: KText.label(color: KColors.ink)),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 48),
          children: [
            const _Section('LOGO'),
            const _Frame(child: Center(child: KotobaLogo(size: 72))),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: _Frame(
                    dark: true,
                    child: Center(
                      child: Container(
                        width: 72,
                        height: 72,
                        alignment: Alignment.center,
                        color: KColors.paper,
                        child: Text(
                          '言',
                          style: KText.serif(
                            size: 40,
                            weight: FontWeight.w500,
                            height: 1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: _Frame(
                    child: Center(
                      child: Container(
                        width: 72,
                        height: 72,
                        alignment: Alignment.center,
                        color: KColors.ink,
                        child: Text(
                          '言',
                          style: KText.serif(
                            size: 40,
                            weight: FontWeight.w500,
                            color: KColors.paper,
                            height: 1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const _Note(
              'Seal 言 on paper or on ink. PNG exports of everything on this page live in the assets/ folder of the repo.',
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
            _Frame(child: Center(child: BoldGlyph('言', 120))),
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
  final bool dark;
  final double pad;
  final Alignment align;
  const _Frame({
    required this.child,
    this.dark = false,
    this.pad = 24,
    this.align = Alignment.center,
  });

  @override
  Widget build(BuildContext context) => Container(
    width: double.infinity,
    padding: EdgeInsets.all(pad),
    alignment: align,
    decoration: BoxDecoration(
      color: dark ? KColors.ink : KColors.card,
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
      height: 60,
      decoration: BoxDecoration(
        color: dark ? KColors.ink : KColors.card,
        border: Border.all(color: KColors.ink, width: 3),
        boxShadow: [BoxShadow(color: KColors.ink, offset: const Offset(3, 3))],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: KText.mono(
              size: 11,
              weight: FontWeight.w700,
              letterSpacing: 2,
              color: fg,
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
