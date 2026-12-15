import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:kippu_kana/kippu_kana.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import 'glossary.dart';
import 'notebook_repository.dart';
import 'word_sheet.dart';

/// Text made of words that can be tapped for their meaning, set slightly
/// apart. Owns the gesture recognizers of its spans.
class WordText extends StatefulWidget {
  const WordText({super.key, required this.builder});

  /// Builds the spans, using [WordSpans] for each tappable word.
  final List<InlineSpan> Function(WordSpans words) builder;

  @override
  State<WordText> createState() => _WordTextState();
}

/// Makes the spans of the words.
class WordSpans {
  WordSpans._(this._context, this._recognizers);

  final BuildContext _context;
  final List<TapGestureRecognizer> _recognizers;

  /// The spans for [word]: tappable when [word] has a glossary entry and
  /// [enabled], plain text otherwise.
  List<InlineSpan> call(
    String word,
    TextStyle style, {
    String? reading,
    String source = '',
    bool enabled = true,
  }) {
    final entry = enabled ? Glossary.of(word, reading) : null;
    if (entry == null) return [TextSpan(text: word, style: style)];
    final tap = TapGestureRecognizer()
      ..onTap = () => showWordSheet(
        _context,
        SavedWord(
          word: entry.word,
          reading: entry.reading,
          meaning: entry.meanings['en'] ?? '',
          source: source,
        ),
      );
    _recognizers.add(tap);
    return [
      TextSpan(
        text: word,
        recognizer: tap,
        mouseCursor: SystemMouseCursors.click,
        style: style,
      ),
      // A little room shows where each word ends.
      const WidgetSpan(child: SizedBox(width: 3)),
    ];
  }
}

class _WordTextState extends State<WordText> {
  final _recognizers = <TapGestureRecognizer>[];

  @override
  void initState() {
    super.initState();
    Glossary.load().then((_) {
      if (mounted) setState(() {});
    });
  }

  void _clear() {
    for (final r in _recognizers) {
      r.dispose();
    }
    _recognizers.clear();
  }

  @override
  void dispose() {
    _clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _clear();
    return Text.rich(
      TextSpan(children: widget.builder(WordSpans._(context, _recognizers))),
    );
  }
}

/// One word with its Latin letters right under it.
class Ruby {
  const Ruby(this.top, this.romaji, {this.sticks = false});

  /// The word as written, or a blank of a quiz.
  final Widget top;
  final String romaji;

  /// Punctuation, which never starts a line of its own.
  final bool sticks;
}

/// How a word of a story sounds, in Latin letters.
String storyRomaji(String word, [String? reading]) => switch (word) {
  'は' => 'wa',
  'へ' => 'e',
  _ => toRomaji(reading ?? Glossary.of(word)?.reading ?? word),
};

/// Room above and under a word, so that blanks and words line up.
const rubyPadding = EdgeInsets.only(top: 1, bottom: 4);

/// A word that opens its meaning, over its romaji.
Ruby rubyWord(
  BuildContext context,
  String word,
  TextStyle style, {
  String? reading,
  String source = '',
  bool enabled = true,
}) {
  final punctuation = word == '。' || word == '、';
  final entry = enabled ? Glossary.of(word, reading) : null;
  Widget top = Padding(
    padding: rubyPadding,
    child: Text(word, style: style),
  );
  if (entry != null) {
    top = MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => showWordSheet(
          context,
          SavedWord(
            word: entry.word,
            reading: entry.reading,
            meaning: entry.meanings['en'] ?? '',
            source: source,
          ),
        ),
        child: top,
      ),
    );
  }
  return Ruby(
    top,
    // A full stop needs no spelling out.
    punctuation ? '' : storyRomaji(word, reading),
    sticks: punctuation,
  );
}

/// Japanese set word by word, so that every line has its romaji under it.
class RubyText extends StatefulWidget {
  const RubyText({super.key, required this.builder});

  final List<Ruby> Function() builder;

  @override
  State<RubyText> createState() => _RubyTextState();
}

class _RubyTextState extends State<RubyText> {
  @override
  void initState() {
    super.initState();
    Glossary.load().then((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final groups = <List<Ruby>>[];
    for (final r in widget.builder()) {
      r.sticks && groups.isNotEmpty ? groups.last.add(r) : groups.add([r]);
    }
    return Wrap(
      spacing: 7,
      runSpacing: 12,
      children: [
        for (final group in groups)
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (final (i, r) in group.indexed)
                i == 0 ? Flexible(child: _word(r)) : _word(r),
            ],
          ),
      ],
    );
  }

  Widget _word(Ruby r) => Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      r.top,
      Text(r.romaji, style: KText.mono(size: 11, color: KColors.inkSoft)),
    ],
  );
}

/// Says that the words can be tapped, since nothing marks them.
class TapWordsHint extends StatelessWidget {
  const TapWordsHint({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 14),
    child: Row(
      children: [
        Icon(Icons.touch_app_outlined, size: 17, color: KColors.inkSoft),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            tr.tapWordsHint,
            style: KText.serif(
              size: 14,
              color: KColors.inkSoft,
              style: FontStyle.italic,
            ),
          ),
        ),
      ],
    ),
  );
}
