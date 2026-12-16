import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kippu_kana/kippu_kana.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../../theme/motion.dart';
import '../settings/app_settings.dart';
import '../study/widgets/card_parts.dart';
import '../study/widgets/ticket.dart';
import 'kana_progress.dart';
import 'kana_words.dart';
import 'kana_widgets.dart';

/// Practice for one line, inside the lesson page: no screen of its own. It
/// asks every kana of the line, plus a few from earlier lines that are still
/// shaky, and goes again as often as wanted. A kana counts as known after
/// two clean rounds.
class KanaPractice extends StatefulWidget {
  const KanaPractice({
    super.key,
    required this.line,
    required this.mix,
    required this.onNext,
  });

  final KanaRow line;

  /// Kana of earlier lines that are not firm yet.
  final List<Gana> mix;

  /// Moves on to the next line, when there is one.
  final VoidCallback? onNext;

  @override
  State<KanaPractice> createState() => _KanaPracticeState();
}

enum _Phase { idle, play, done }

class _KanaPracticeState extends State<KanaPractice> {
  static var _typed = false;

  final _progress = KanaProgress();
  final _field = TextEditingController();
  final _focus = FocusNode();

  var _phase = _Phase.idle;
  late KanaRound _round;
  List<String> _choices = const [];
  Gana? _lastMiss;

  List<Gana> get _pool => [...widget.line.gana, ...widget.mix];

  @override
  void dispose() {
    _field.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _start() {
    _round = KanaRound(_pool);
    _lastMiss = null;
    _field.clear();
    _deal();
    setState(() => _phase = _Phase.play);
    if (_typed) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focus.requestFocus();
      });
    }
  }

  void _deal() {
    final g = _round.current;
    if (g == null) return;
    final script = isKatakana(g.char)
        ? KanaScript.katakana
        : KanaScript.hiragana;
    _choices = readingChoices(g, allKana([script], marked: widget.line.marked));
  }

  void _answer(String reading) {
    final g = _round.current;
    if (g == null || _phase != _Phase.play) return;
    final firstTry = !_round.missed.any((m) => m.char == g.char);
    final right = _round.answer(reading);
    _progress.record(g.char, right: right, lesson: true, firstTry: firstTry);
    if (AppSettings.instance.haptics) {
      right ? HapticFeedback.selectionClick() : HapticFeedback.heavyImpact();
    }
    _field.clear();
    _lastMiss = right ? null : g;
    if (_round.isDone) {
      _focus.unfocus();
      setState(() => _phase = _Phase.done);
    } else {
      _deal();
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) => switch (_phase) {
    _Phase.idle => _idle(),
    _Phase.play => _play(),
    _Phase.done => _done(),
  };

  Widget _modeToggle() => Row(
    children: [
      Expanded(
        child: KanaButton(
          tr.kanaTap.toUpperCase(),
          filled: !_typed,
          onTap: () => setState(() => _typed = false),
        ),
      ),
      const SizedBox(width: 10),
      Expanded(
        child: KanaButton(
          tr.kanaType.toUpperCase(),
          filled: _typed,
          onTap: () => setState(() => _typed = true),
        ),
      ),
    ],
  );

  Widget _idle() => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (widget.mix.isNotEmpty)
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            tr.kanaPracticeMix,
            textAlign: TextAlign.center,
            style: KText.serif(
              size: 14,
              color: KColors.inkSoft,
              style: FontStyle.italic,
            ),
          ),
        ),
      _modeToggle(),
      const SizedBox(height: 10),
      KanaButton(tr.kanaPractise.toUpperCase(), filled: true, onTap: _start),
    ],
  );

  Widget _play() {
    final g = _round.current!;
    final miss = _lastMiss;
    final done = _round.total - _round.remaining;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          tr.kanaLeft(_round.remaining).toUpperCase(),
          style: KText.label(size: 10),
        ),
        const SizedBox(height: 8),
        Container(
          height: 12,
          alignment: AlignmentDirectional.centerStart,
          decoration: framed(width: 2.5, shadow: 3),
          child: AnimatedFractionallySizedBox(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            alignment: AlignmentDirectional.centerStart,
            widthFactor: done / _round.total,
            heightFactor: 1,
            child: ColoredBox(color: KColors.ink),
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: Shake(
            count: _round.mistakes,
            child: Container(
              width: 150,
              height: 150,
              alignment: Alignment.center,
              decoration: framed(
                filled: miss != null,
                width: cardFrameWidth,
                shadow: 6,
              ),
              child: Pop(
                key: ValueKey('${g.char}-${_round.remaining}'),
                from: 0.7,
                duration: const Duration(milliseconds: 160),
                child: Text(
                  g.char,
                  textScaler: TextScaler.noScaling,
                  style: KText.serif(
                    size: 90,
                    color: miss == null ? KColors.ink : KColors.card,
                    height: 1.1,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 44,
          child: Center(
            child: miss == null
                ? null
                : Text(
                    '${miss.char} = ${miss.romaji}',
                    style: KText.mono(size: 15, weight: FontWeight.w700),
                  ),
          ),
        ),
        if (_typed)
          TextField(
            controller: _field,
            focusNode: _focus,
            autocorrect: false,
            enableSuggestions: false,
            textAlign: TextAlign.center,
            textDirection: TextDirection.ltr,
            style: KText.mono(size: 26),
            cursorColor: KColors.ink,
            onChanged: (t) {
              if (_round.judge(t) != AnswerState.partial) _answer(t);
            },
            onSubmitted: (v) {
              _answer(v);
              _focus.requestFocus();
            },
            decoration: InputDecoration(
              hintText: tr.kanaTypeHint,
              hintStyle: KText.mono(size: 14, color: KColors.inkFaint),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.zero,
                borderSide: BorderSide(color: KColors.ink, width: 3),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.zero,
                borderSide: BorderSide(color: KColors.ink, width: 3),
              ),
            ),
          )
        else
          GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            // A height of its own: the width of a narrow phone would squash
            // the labels.
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              mainAxisExtent: 54,
            ),
            padding: const EdgeInsets.only(right: 4, bottom: 4),
            children: [
              for (final c in _choices)
                KanaButton(c, size: 17, haptic: false, onTap: () => _answer(c)),
            ],
          ),
      ],
    );
  }

  Widget _done() {
    final missed = _round.missed;
    final known =
        _progress.knownAmong(widget.line.gana) == widget.line.gana.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Pop(
            from: 0.3,
            child: BoldGlyph(missed.isEmpty ? '完' : '了', 72),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          tr.kanaMistakes(_round.mistakes),
          textAlign: TextAlign.center,
          style: KText.mono(size: 13, color: KColors.inkSoft),
        ),
        if (missed.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            textDirection: TextDirection.ltr,
            spacing: 10,
            runSpacing: 10,
            children: [
              for (final g in missed)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: framed(width: 2, shadow: 3),
                  child: Text(
                    '${g.char} ${g.romaji}',
                    style: KText.serif(size: 17),
                  ),
                ),
            ],
          ),
        ],
        const SizedBox(height: 14),
        Text(
          known ? tr.kanaLineKnown : tr.kanaLineNotYet,
          textAlign: TextAlign.center,
          style: KText.serif(size: 14, height: 1.4),
        ),
        const SizedBox(height: 16),
        if (known && widget.onNext != null) ...[
          KanaButton(
            tr.kanaNextRow.toUpperCase(),
            filled: true,
            onTap: widget.onNext,
          ),
          const SizedBox(height: 10),
        ],
        KanaButton(
          tr.kanaPlayAgain.toUpperCase(),
          filled: !(known && widget.onNext != null),
          onTap: _start,
        ),
      ],
    );
  }
}
