import '../repositories/kanji_meanings.dart';
import 'package:flutter/material.dart';
import '../../../l10n/locale_controller.dart';
import 'package:kotoba_kana/kotoba_kana.dart';
import '../../../theme/app_theme.dart';
import '../models/kanji.dart';
import '../repositories/kanji_index.dart';
import '../sentence_readings.dart';
import 'tap_tip.dart';

bool _isKanji(String ch) {
  final c = ch.codeUnitAt(0);
  return (c >= 0x4E00 && c <= 0x9FFF) || c == 0x3005;
}

/// An example sentence in which every kanji can be tapped to see how it is
/// read here and what it means. The kanji being studied is bold.
class SentenceText extends StatelessWidget {
  final String sentence;
  final String? furigana;
  final String reading;
  final String target;
  const SentenceText({
    super.key,
    required this.sentence,
    required this.target,
    this.furigana,
    this.reading = '',
  });

  @override
  Widget build(BuildContext context) {
    final readings = parseSentenceReadings(
      sentence,
      furigana,
      reading: reading,
    );
    final base = KText.serif(size: 20, height: 1.5);
    return Text.rich(
      TextSpan(
        children: [
          for (var i = 0; i < sentence.length; i++)
            if (_isKanji(sentence[i]))
              WidgetSpan(
                alignment: PlaceholderAlignment.baseline,
                baseline: TextBaseline.alphabetic,
                child: _KanjiTap(
                  ch: sentence[i],
                  reading: readings[i],
                  isTarget: sentence[i] == target,
                  style: base,
                ),
              )
            else
              TextSpan(text: sentence[i], style: base),
        ],
      ),
    );
  }
}

class _KanjiTap extends StatelessWidget {
  final String ch;
  final CharReading? reading;
  final bool isTarget;
  final TextStyle style;
  const _KanjiTap({
    required this.ch,
    required this.reading,
    required this.isTarget,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () async {
          final index = await KanjiIndex.instance.load();
          if (!context.mounted) return;
          showTip(
            context,
            KanjiTip(ch: ch, reading: reading, kanji: index[ch]),
          );
        },
        child: Container(
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                color: isTarget ? KColors.ink : KColors.inkFaint,
                width: isTarget ? 3 : 1.5,
              ),
            ),
          ),
          child: Text(
            ch,
            style: isTarget
                ? style.copyWith(fontWeight: FontWeight.w700)
                : style,
          ),
        ),
      ),
    );
  }
}

/// What a tapped kanji shows: its reading in this sentence (with romaji) and
/// its meaning, plus its usual readings.
class KanjiTip extends StatelessWidget {
  final String ch;
  final CharReading? reading;
  final Kanji? kanji;
  const KanjiTip({super.key, required this.ch, this.reading, this.kanji});

  @override
  Widget build(BuildContext context) {
    final r = reading;
    final k = kanji;
    final light = KText.serif(size: 15, color: KColors.card);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              ch,
              style: KText.serif(
                size: 44,
                weight: FontWeight.w700,
                color: KColors.card,
                height: 1,
              ),
            ),
            const SizedBox(width: 14),
            if (r != null)
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      r.reading,
                      style: KText.serif(
                        size: 22,
                        weight: FontWeight.w500,
                        color: KColors.card,
                      ),
                    ),
                    Text(
                      toRomaji(r.reading),
                      style: KText.mono(
                        size: 14,
                        weight: FontWeight.w700,
                        color: KColors.card,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        if (r != null && r.word != null) ...[
          const SizedBox(height: 8),
          Text(
            tr.readAsPartOf(r.word!),
            style: light.copyWith(fontSize: 13, fontStyle: FontStyle.italic),
          ),
        ],
        if (k != null) ...[
          const SizedBox(height: 12),
          tipLabel(tr.meaningLabel.toUpperCase()),
          const SizedBox(height: 4),
          Text(k.localMeanings.take(3).join(', '), style: light),
          const SizedBox(height: 12),
          tipLabel(tr.usualReadings.toUpperCase()),
          const SizedBox(height: 4),
          if (k.onyomi.isNotEmpty)
            Text(
              '${tr.labelOn.toUpperCase()}  ${k.onyomi.join(' ')}',
              style: light.copyWith(fontSize: 14),
            ),
          if (k.kunyomi.isNotEmpty)
            Text(
              '${tr.labelKun.toUpperCase()}  ${k.kunyomi.join(' ')}',
              style: light.copyWith(fontSize: 14),
            ),
        ],
        if (r == null && k == null) Text(tr.noDataForKanji, style: light),
      ],
    );
  }
}
