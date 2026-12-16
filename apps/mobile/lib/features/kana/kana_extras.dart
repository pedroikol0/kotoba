import 'package:flutter/material.dart';
import 'package:kippu_kana/kippu_kana.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../study/widgets/speak_button.dart';
import 'kana_stories.dart';
import 'kana_strokes.dart';
import 'kana_words.dart';

/// What helps to remember the kana on the card: the sound it shares with a
/// hiragana, how a marked kana is made, an everyday word and any trap in
/// how it is read.
List<Widget> kanaExtras(Gana g, {bool story = true, bool word = true}) {
  final hira = toHiragana(g.char);
  final marked = markedFrom(hira);
  final katakana = isKatakana(g.char);
  final wordOf = wordFor(hira);
  final tip = tipFor(hira);
  final origin = originOf(g.char);
  Widget note(String text, {bool soft = true}) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: KText.serif(
        size: 14,
        height: 1.4,
        color: soft ? KColors.inkSoft : KColors.ink,
      ),
    ),
  );
  return [
    if (katakana) note(tr.kanaSameAs(hira), soft: false),
    if (origin != null) note(tr.kanaOrigin(origin)),
    if (story && storyOf(g.char) != null) note(storyOf(g.char)!, soft: false),
    if (marked != null) ...[
      Padding(
        padding: const EdgeInsets.only(top: 14),
        child: Text(
          '${katakana ? String.fromCharCode(marked.base.runes.first + 0x60) : marked.base} ${marked.mark} = ${g.char}',
          textDirection: TextDirection.ltr,
          textAlign: TextAlign.center,
          style: KText.serif(size: 24, weight: FontWeight.w700),
        ),
      ),
      note(marked.mark == '゛' ? tr.kanaMarkDakuten : tr.kanaMarkHandakuten),
    ],
    if (tip != null) note(tip, soft: false),
    KanaStrokes(g.char, key: ValueKey('strokes-${g.char}')),
    // Katakana words are for later: the word shown is hiragana.
    if (word && wordOf != null && !katakana)
      Padding(
        padding: const EdgeInsets.only(top: 14),
        child: Container(
          padding: const EdgeInsets.only(top: 10),
          decoration: BoxDecoration(
            border: Border(top: BorderSide(color: KColors.line, width: 1.5)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(wordOf.japanese, style: KText.serif(size: 22)),
                    Text(
                      wordOf.romaji,
                      textDirection: TextDirection.ltr,
                      style: KText.mono(size: 12, color: KColors.inkSoft),
                    ),
                    Text(
                      wordOf.meaning,
                      style: KText.serif(size: 14, style: FontStyle.italic),
                    ),
                  ],
                ),
              ),
              SpeakButton(wordOf.japanese),
            ],
          ),
        ),
      ),
  ];
}
