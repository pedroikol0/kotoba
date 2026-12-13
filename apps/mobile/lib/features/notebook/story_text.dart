import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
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
