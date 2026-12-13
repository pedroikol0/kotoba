import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kotoba_kana/kotoba_kana.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../settings/app_settings.dart';
import '../study/speech.dart';
import 'kana_progress.dart';
import 'kana_widgets.dart';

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
  bool get _typing => !_isDrill && _typed;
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
    final right = _round.answer(reading);
    _progress.record(gana.char, right: right);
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
    if (_isDrill) return;
    final record = await _progress.submit(_bestKey, _time);
    if (mounted) setState(() => _newRecord = record);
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

  /// The kana of the lesson, one at a time, before practising them.
  Widget _buildStudy() {
    final kana = widget.drill!.gana;
    final g = kana[_card];
    final last = _card == kana.length - 1;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          '${_card + 1} / ${kana.length}',
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
          style: KText.mono(size: 12, color: KColors.inkSoft),
        ),
        const SizedBox(height: 16),
        Center(
          child: Semantics(
            button: true,
            label: '${g.char} ${g.romaji}',
            excludeSemantics: true,
            child: GestureDetector(
              onTap: () => Speech.instance.speak(g.char),
              child: KanaSeal(g.char, size: 180),
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          g.romaji,
          textAlign: TextAlign.center,
          textDirection: TextDirection.ltr,
          style: KText.mono(size: 30, weight: FontWeight.w700),
        ),
        const SizedBox(height: 10),
        Text(
          tr.kanaStudyHint,
          textAlign: TextAlign.center,
          style: KText.serif(
            size: 14,
            color: KColors.inkSoft,
            style: FontStyle.italic,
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
      ],
    );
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
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (final s in KanaScript.values)
              Semantics(
                button: true,
                selected: _scripts.contains(s),
                label: scriptName(s),
                excludeSemantics: true,
                child: GestureDetector(
                  onTap: () => setState(
                    () => _scripts.contains(s)
                        ? _scripts.remove(s)
                        : _scripts.add(s),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    child: Column(
                      children: [
                        KanaSeal(
                          s == KanaScript.hiragana ? 'あ' : 'ア',
                          size: 104,
                          filled: _scripts.contains(s),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          scriptName(s).toUpperCase(),
                          style: KText.label(size: 10, color: KColors.ink),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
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

  Widget _buildCountdown() =>
      Center(child: Text('$_count', style: KText.serif(size: 160, height: 1)));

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
        LinearProgressIndicator(
          value: done / _round.total,
          minHeight: 6,
          color: KColors.ink,
          backgroundColor: KColors.line,
        ),
        const SizedBox(height: 20),
        // Turns to ink while the last mistake is shown.
        Center(
          child: Container(
            width: 180,
            height: 180,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: miss == null ? KColors.card : KColors.ink,
              border: Border.all(color: KColors.ink, width: 4),
            ),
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
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 1.9,
            children: [
              for (final c in _choices)
                KanaButton(c, size: 17, onTap: () => _answer(c)),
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
        Center(child: KanaSeal(missed.isEmpty ? '完' : '了', size: 96)),
        const SizedBox(height: 18),
        if (!_isDrill)
          Text(
            stopwatchLabel(_time),
            textAlign: TextAlign.center,
            textDirection: TextDirection.ltr,
            style: KText.serif(size: 64, weight: FontWeight.w700),
          ),
        if (_newRecord)
          Text(
            tr.kanaNewRecord.toUpperCase(),
            textAlign: TextAlign.center,
            style: KText.label(color: KColors.ink, size: 13),
          ),
        const SizedBox(height: 8),
        Text(
          tr.kanaMistakes(_round.mistakes),
          textAlign: TextAlign.center,
          style: KText.mono(size: 13, color: KColors.inkSoft),
        ),
        if (missed.isNotEmpty) ...[
          const SizedBox(height: 18),
          Wrap(
            alignment: WrapAlignment.center,
            textDirection: TextDirection.ltr,
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final g in missed)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(color: KColors.ink, width: 1.5),
                  ),
                  child: Text(
                    '${g.char} ${g.romaji}',
                    style: KText.serif(size: 17),
                  ),
                ),
            ],
          ),
        ],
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
