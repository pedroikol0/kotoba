import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kippu_kana/kippu_kana.dart';
import '../celebrate/celebration_page.dart';
import '../celebrate/moment.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../settings/app_settings.dart';
import '../study/speech.dart';
import '../study/widgets/card_parts.dart';
import '../study/widgets/speak_button.dart';
import '../study/widgets/ticket.dart';
import '../guide/guide_page.dart';
import 'kana_progress.dart';
import 'kana_stories.dart';
import 'kana_strokes.dart';
import 'kana_words.dart';
import 'kana_widgets.dart';
import '../../theme/motion.dart';

enum _Stage { setup, countdown, play, done }

/// The time attack, or with [drill] a lesson on one row: the kana one by one,
/// then an untimed practice.
class KanaGamePage extends StatefulWidget {
  final KanaRow? drill;

  /// The lessons after [drill].
  final List<KanaRow> next;

  const KanaGamePage({super.key, this.drill, this.next = const []});

  @override
  State<KanaGamePage> createState() => _KanaGamePageState();
}

class _KanaGamePageState extends State<KanaGamePage> {
  // The choices of the last round are offered again.
  static final _scripts = {KanaScript.hiragana};
  static var _marked = false;
  static var _typed = false;

  final _progress = KanaProgress();
  final _clock = Stopwatch();
  final _field = TextEditingController();
  final _focus = FocusNode();
  Timer? _tick;

  var _stage = _Stage.setup;
  var _count = 3;
  late KanaRound _round;
  List<Gana> _pool = const [];
  List<String> _choices = const [];
  Gana? _lastMiss;
  var _newRecord = false;

  /// The card being looked at in a lesson.
  var _card = 0;

  bool get _isDrill => widget.drill != null;
  bool get _typing => _typed;
  Duration get _time => _clock.elapsed + _round.penalties;
  String get _bestKey =>
      KanaProgress.bestKey(_scripts, marked: _marked, typed: _typed);

  @override
  void dispose() {
    _tick?.cancel();
    _field.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _start() {
    _pool = _isDrill ? widget.drill!.gana : allKana(_scripts, marked: _marked);
    _round = KanaRound(_pool);
    _lastMiss = null;
    _newRecord = false;
    _clock.reset();
    _field.clear();
    _tick?.cancel();
    if (_isDrill) {
      _go();
      return;
    }
    setState(() {
      _stage = _Stage.countdown;
      _count = 3;
    });
    _tick = Timer.periodic(const Duration(milliseconds: 700), (t) {
      if (_count > 1) {
        setState(() => _count--);
      } else {
        t.cancel();
        _go();
      }
    });
  }

  void _go() {
    _deal();
    setState(() => _stage = _Stage.play);
    if (!_isDrill) {
      _clock.start();
      _tick = Timer.periodic(
        const Duration(milliseconds: 100),
        (_) => setState(() {}),
      );
    }
    // Ask once the field is on screen: asked earlier, the web build shows a
    // cursor but sends no keys to it.
    if (_typing) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _focus.requestFocus();
      });
    }
  }

  /// Offers readings for the current kana. A drill row is too small to fill
  /// the choices, so its wrong ones come from the whole script.
  void _deal() {
    final g = _round.current;
    if (g == null) return;
    var pool = _pool;
    if (_isDrill) {
      final script = g.char.runes.first >= 0x30A0
          ? KanaScript.katakana
          : KanaScript.hiragana;
      pool = allKana([script], marked: widget.drill!.marked);
    }
    _choices = readingChoices(g, pool);
  }

  void _answer(String reading) {
    final gana = _round.current;
    if (gana == null || _stage != _Stage.play) return;
    final firstTry = !_round.missed.any((m) => m.char == gana.char);
    final right = _round.answer(reading);
    _progress.record(
      gana.char,
      right: right,
      lesson: _isDrill,
      firstTry: firstTry,
    );
    if (AppSettings.instance.haptics) {
      right ? HapticFeedback.selectionClick() : HapticFeedback.heavyImpact();
    }
    _field.clear();
    _lastMiss = right ? null : gana;
    if (_round.isDone) {
      _finish();
    } else {
      _deal();
      setState(() {});
    }
  }

  Future<void> _finish() async {
    _clock.stop();
    _tick?.cancel();
    _focus.unfocus();
    setState(() => _stage = _Stage.done);
    // Practising a row is learning: the cheer is kept for the challenge.
    if (_isDrill) return;
    final time = _time;
    final record = await _progress.submit(_bestKey, time);
    if (!mounted) return;
    setState(() => _newRecord = record);
    final label = stopwatchLabel(time);
    await celebrate(
      context,
      record ? Moment.record(label) : Moment.challenge(label),
    );
  }

  void _onTyped(String text) {
    // A mistake counts as soon as no reading can follow from the letters.
    if (_round.judge(text) != AnswerState.partial) _answer(text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(
          (!_isDrill
                  ? tr.timeAttack
                  : _stage == _Stage.setup
                  ? tr.kanaLearn
                  : tr.kanaPracticeRow)
              .toUpperCase(),
          style: KText.label(color: KColors.ink, size: 13),
        ),
        leading: KIconButton(
          icon: Icons.close,
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          // In a lesson the (!) follows the kana on the card: it pulses when
          // this one has a trap the guide explains.
          if (_isDrill && _stage == _Stage.setup) _lessonHelp(),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: switch (_stage) {
                _Stage.setup => _isDrill ? _buildStudy() : _buildSetup(),
                _Stage.countdown => _buildCountdown(),
                _Stage.play => _buildPlay(),
                _Stage.done => _buildDone(),
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _lessonHelp() {
    final char = widget.drill!.gana[_card].char;
    final topic = hintTopicFor(char);
    return GuideButton(
      topic: topic ?? 'kanamethod',
      hint: topic != null || _card == 0,
    );
  }

  /// The kana of the lesson, one at a time, before practising them.
  Widget _buildStudy() {
    final kana = widget.drill!.gana;
    final g = kana[_card];
    final last = _card == kana.length - 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          button: true,
          label: '${g.char} ${g.romaji}',
          excludeSemantics: true,
          child: Pressable(
            behavior: HitTestBehavior.opaque,
            onTap: () => Speech.instance.speak(g.char),
            child: Ticket(
              body: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Wrap(
                      alignment: WrapAlignment.spaceBetween,
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        Stamp('\u200E${_card + 1} / ${kana.length}\u200E'),
                        Icon(Icons.volume_up, color: KColors.ink),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Center(child: BoldGlyph(g.char, 130)),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
              stub: Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: Column(
                  children: [
                    Text(
                      g.romaji,
                      textDirection: TextDirection.ltr,
                      style: KText.mono(size: 30, weight: FontWeight.w700),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      tr.kanaStudyHint,
                      textAlign: TextAlign.center,
                      style: KText.serif(
                        size: 14,
                        color: KColors.inkSoft,
                        style: FontStyle.italic,
                      ),
                    ),
                    ..._extras(g),
                  ],
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 28),
        KanaButton(
          (last ? tr.kanaPractise : tr.kanaNext).toUpperCase(),
          filled: true,
          onTap: last ? _start : () => _show(_card + 1),
        ),
        const SizedBox(height: 10),
        KanaButton(
          tr.kanaPrevious.toUpperCase(),
          onTap: _card == 0 ? null : () => _show(_card - 1),
        ),
        if (last) ...[
          const SizedBox(height: 22),
          // How to practise: pick the reading, or write it.
          Row(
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
          ),
        ],
      ],
    );
  }

  /// What helps to remember the kana on the card: the sound it shares with a
  /// hiragana, how a marked kana is made, an everyday word and any trap in
  /// how it is read.
  List<Widget> _extras(Gana g) {
    final hira = toHiragana(g.char);
    final marked = markedFrom(hira);
    final katakana = isKatakana(g.char);
    final word = wordFor(hira);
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
      if (storyOf(g.char) != null) note(storyOf(g.char)!, soft: false),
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
      if (word != null && !katakana)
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
                      Text(word.japanese, style: KText.serif(size: 22)),
                      Text(
                        word.romaji,
                        textDirection: TextDirection.ltr,
                        style: KText.mono(size: 12, color: KColors.inkSoft),
                      ),
                      Text(
                        word.meaning,
                        style: KText.serif(size: 14, style: FontStyle.italic),
                      ),
                    ],
                  ),
                ),
                SpeakButton(word.japanese),
              ],
            ),
          ),
        ),
    ];
  }

  void _show(int card) {
    setState(() => _card = card);
    Speech.instance.speak(widget.drill!.gana[card].char);
  }

  Widget _buildSetup() {
    final best = _scripts.isEmpty ? null : _progress.best(_bestKey);
    final count = allKana(_scripts, marked: _marked).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final s in KanaScript.values) ...[
                if (s != KanaScript.values.first) const SizedBox(width: 18),
                Expanded(child: _scriptCard(s)),
              ],
            ],
          ),
        ),
        const SizedBox(height: 28),
        KanaButton(
          tr.kanaDakuten.toUpperCase(),
          filled: _marked,
          onTap: () => setState(() => _marked = !_marked),
        ),
        const SizedBox(height: 14),
        Row(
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
        ),
        const SizedBox(height: 28),
        Text(
          _scripts.isEmpty
              ? tr.kanaPickOne
              : best == null
              ? tr.kanaNoBest
              : tr.kanaBest(stopwatchLabel(best)),
          textAlign: TextAlign.center,
          style: KText.mono(size: 13, color: KColors.inkSoft),
        ),
        const SizedBox(height: 14),
        KanaButton(
          '${tr.kanaStart.toUpperCase()}${count == 0 ? '' : '  ·  $count'}',
          filled: _scripts.isNotEmpty,
          size: 14,
          onTap: _scripts.isEmpty ? null : _start,
        ),
      ],
    );
  }

  /// A script to include or leave out, shaped like a shelf on the home page.
  Widget _scriptCard(KanaScript s) {
    final on = _scripts.contains(s);
    return Semantics(
      button: true,
      selected: on,
      label: scriptName(s),
      excludeSemantics: true,
      child: Pressable(
        behavior: HitTestBehavior.opaque,
        onTap: () => setState(() => on ? _scripts.remove(s) : _scripts.add(s)),
        child: Ticket(
          shadow: 5,
          body: Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 2),
            child: Column(
              children: [
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: Icon(
                    on ? Icons.check_box : Icons.check_box_outline_blank,
                    size: 22,
                    color: KColors.ink,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: BoldGlyph(s == KanaScript.hiragana ? 'あ' : 'ア', 58),
                ),
              ],
            ),
          ),
          stub: Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 10),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Stamp(scriptName(s), filled: on),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCountdown() => Center(
    child: Container(
      width: 200,
      height: 200,
      alignment: Alignment.center,
      decoration: framed(width: cardFrameWidth, shadow: 6),
      child: Pop(
        key: ValueKey(_count),
        from: 0.4,
        child: BoldGlyph('$_count', 130),
      ),
    ),
  );

  Widget _buildPlay() {
    final g = _round.current!;
    final miss = _lastMiss;
    final done = _round.total - _round.remaining;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                tr.kanaLeft(_round.remaining).toUpperCase(),
                style: KText.label(size: 10),
              ),
            ),
            if (!_isDrill)
              Text(
                stopwatchLabel(_time),
                textDirection: TextDirection.ltr,
                style: KText.mono(size: 22, weight: FontWeight.w700),
              ),
          ],
        ),
        const SizedBox(height: 8),
        Container(
          height: 14,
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
        const SizedBox(height: 20),
        // Turns to ink while the last mistake is shown.
        Center(
          child: Shake(
            count: _round.mistakes,
            child: Container(
              width: 180,
              height: 180,
              alignment: Alignment.center,
              decoration: framed(
                filled: miss != null,
                width: cardFrameWidth,
                shadow: 6,
              ),
              child: Pop(
                key: ValueKey(g.char),
                from: 0.7,
                duration: const Duration(milliseconds: 160),
                child: Text(
                  g.char,
                  textScaler: TextScaler.noScaling,
                  style: KText.serif(
                    size: 108,
                    color: miss == null ? KColors.ink : KColors.card,
                    height: 1.1,
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(
          height: 48,
          child: Center(
            child: miss == null
                ? null
                : Text(
                    '${miss.char} = ${miss.romaji}'
                    '${_isDrill ? '' : '   ${tr.kanaPenalty}'}',
                    style: KText.mono(size: 15, weight: FontWeight.w700),
                  ),
          ),
        ),
        if (_typing)
          TextField(
            controller: _field,
            focusNode: _focus,
            autocorrect: false,
            enableSuggestions: false,
            textAlign: TextAlign.center,
            textDirection: TextDirection.ltr,
            style: KText.mono(size: 26),
            cursorColor: KColors.ink,
            onChanged: _onTyped,
            // Enter gives up on the kana.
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
          GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            // Room for the shadows of the last row and column.
            padding: const EdgeInsets.only(right: 4, bottom: 4),
            childAspectRatio: 1.9,
            children: [
              for (final c in _choices)
                KanaButton(
                  c,
                  size: 17,
                  // The answer has its own buzz, right or wrong.
                  haptic: false,
                  onTap: () => _answer(c),
                ),
            ],
          ),
      ],
    );
  }

  Widget _buildDone() {
    final missed = _round.missed;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Ticket(
          body: Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
            child: Column(
              children: [
                Pop(
                  from: 0.3,
                  child: BoldGlyph(missed.isEmpty ? '完' : '了', 88),
                ),
                if (!_isDrill) ...[
                  const SizedBox(height: 10),
                  Text(
                    stopwatchLabel(_time),
                    textDirection: TextDirection.ltr,
                    style: KText.serif(size: 56, weight: FontWeight.w700),
                  ),
                ],
                if (_newRecord) ...[
                  const SizedBox(height: 6),
                  Stamp(tr.kanaNewRecord, filled: true),
                ],
              ],
            ),
          ),
          stub: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  tr.kanaMistakes(_round.mistakes),
                  textAlign: TextAlign.center,
                  style: KText.mono(size: 13, color: KColors.inkSoft),
                ),
                if (missed.isNotEmpty) ...[
                  const SizedBox(height: 14),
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
              ],
            ),
          ),
        ),
        const SizedBox(height: 28),
        if (widget.next.isNotEmpty) ...[
          KanaButton(
            tr.kanaNextRow.toUpperCase(),
            filled: true,
            onTap: () => Navigator.of(context).pushReplacement(
              MaterialPageRoute(
                builder: (_) => KanaGamePage(
                  drill: widget.next.first,
                  next: widget.next.sublist(1),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
        KanaButton(
          tr.kanaPlayAgain.toUpperCase(),
          filled: widget.next.isEmpty,
          onTap: _start,
        ),
        const SizedBox(height: 10),
        KanaButton(
          tr.kanaBackToDojo.toUpperCase(),
          onTap: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
