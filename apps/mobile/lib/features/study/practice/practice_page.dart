import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kippu_srs/kippu_srs.dart';

import '../../../l10n/locale_controller.dart';
import '../../../theme/app_theme.dart';
import '../../../theme/motion.dart';
import '../../settings/app_settings.dart';
import '../models/kanji.dart';
import '../repositories/kanji_repository.dart';
import '../repositories/srs_repository.dart';
import '../speech.dart';
import '../widgets/card_parts.dart';
import '../widgets/flashcard.dart';
import '../widgets/ticket.dart';
import 'practice_session.dart';

/// Practises the kanji written in [chars], of the level [level].
Future<void> openPractice(
  BuildContext context,
  Iterable<String> chars, {
  String level = 'N5',
}) async {
  final wanted = chars.toSet();
  final all = await KanjiRepository().loadJLPT(level);
  final kanji = [
    for (final k in all)
      if (wanted.contains(k.kanji)) k,
  ];
  if (kanji.isEmpty || !context.mounted) return;
  await Navigator.of(
    context,
  ).push(MaterialPageRoute<void>(builder: (_) => PracticePage(kanji: kanji)));
}

/// Flashcards for the chosen kanji, as many times as wanted.
class PracticePage extends StatefulWidget {
  const PracticePage({super.key, required this.kanji});

  final List<Kanji> kanji;

  @override
  State<PracticePage> createState() => _PracticePageState();
}

class _PracticePageState extends State<PracticePage> {
  late PracticeSession _session = PracticeSession(widget.kanji);
  final _card = FlashcardController();
  final _prefs = AppSettings.instance;

  /// Tells each run's cards apart.
  int _run = 0;

  void _answer(Kanji kanji, Rating rating) {
    // A second tap while the card leaves answers nothing.
    if (_session.current?.kanji != kanji.kanji) return;
    setState(() => _session.answer(knew: rating != Rating.again));
    SrsRepository().markStudied(DateTime.now());
  }

  void _restart(List<Kanji> kanji) => setState(() {
    _session = PracticeSession(kanji);
    _run++;
  });

  static final _ratingKeys = <LogicalKeyboardKey, Rating>{
    LogicalKeyboardKey.digit1: Rating.again,
    LogicalKeyboardKey.digit2: Rating.good,
    LogicalKeyboardKey.arrowLeft: Rating.again,
    LogicalKeyboardKey.arrowRight: Rating.good,
  };

  /// As in a study session: Space turns, ← → or 1 2 answer, S skips.
  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    final kanji = _session.current;
    if (event is! KeyDownEvent || kanji == null) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.keyS) {
      setState(_session.skip);
    } else if ((key == LogicalKeyboardKey.space ||
            key == LogicalKeyboardKey.enter) &&
        node.hasPrimaryFocus) {
      _card.flip();
    } else if (_ratingKeys[key] case final rating? when _card.answerShown) {
      _answer(kanji, rating);
    } else {
      return KeyEventResult.ignored;
    }
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) => Focus(
    autofocus: true,
    onKeyEvent: _onKey,
    child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(
          tr.practiceTitle.toUpperCase(),
          style: KText.label(color: KColors.ink, size: 13),
        ),
        leading: KIconButton(
          icon: Icons.close,
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SafeArea(child: _session.isDone ? _done() : _play()),
    ),
  );

  Widget _play() {
    final kanji = _session.current!;
    final key = ValueKey('$_run-${_session.turns}');
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(28, 8, 28, 22),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  height: 14,
                  alignment: AlignmentDirectional.centerStart,
                  decoration: BoxDecoration(
                    border: Border.all(color: KColors.ink, width: 2.5),
                  ),
                  child: AnimatedFractionallySizedBox(
                    duration: const Duration(milliseconds: 350),
                    curve: Curves.easeOutCubic,
                    alignment: AlignmentDirectional.centerStart,
                    widthFactor: _session.known / _session.total,
                    heightFactor: 1,
                    child: ColoredBox(color: KColors.ink),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Text(
                tr.remainingLeft(_session.remaining).toUpperCase(),
                style: KText.mono(
                  size: 12,
                  weight: FontWeight.w700,
                  letterSpacing: 1.5,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Center(
            child: AnimatedSwitcher(
              duration: stillness(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 350),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              layoutBuilder: (current, previous) => Stack(
                alignment: Alignment.center,
                children: [
                  for (final child in [...previous, ?current])
                    IgnorePointer(
                      key: child.key,
                      ignoring: child != current,
                      child: child,
                    ),
                ],
              ),
              transitionBuilder: (child, animation) => SlideTransition(
                position: Tween(
                  begin: Offset(0, child.key == key ? 1.2 : -1.2),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
              child: Flashcard(
                key: key,
                kanji: kanji,
                controller: _card,
                haptics: _prefs.haptics,
                reduceMotion: _prefs.reduceMotion,
                onRevealed: _prefs.autoPlay
                    ? () => Speech.instance.speak(kanji.mainReading)
                    : null,
                onSwipeUp: () => setState(_session.skip),
                onRate: (r) => _answer(kanji, r),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
          child: Text(
            tr.practiceNote,
            textAlign: TextAlign.center,
            style: KText.serif(
              size: 13,
              color: KColors.inkSoft,
              style: FontStyle.italic,
            ),
          ),
        ),
      ],
    );
  }

  Widget _done() {
    final missed = _session.missed;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Ticket(
                body: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                  child: Column(
                    children: [
                      Stamp(tr.practiceDone, filled: true),
                      const SizedBox(height: 14),
                      const Pop(from: 0.3, child: BoldGlyph('完', 96)),
                    ],
                  ),
                ),
                stub: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        tr.practiceSummary(_session.total, missed.length),
                        textAlign: TextAlign.center,
                        style: KText.serif(size: 17, height: 1.4),
                      ),
                      if (missed.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Text(
                          missed.map((k) => k.kanji).join(' '),
                          textAlign: TextAlign.center,
                          style: KText.serif(size: 26, height: 1.4),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              if (missed.isNotEmpty) ...[
                Pressable(
                  onTap: () => _restart([...missed]),
                  child: StubButton(
                    tr.practiceMissed(missed.length),
                    filled: true,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Pressable(
                onTap: () => _restart(widget.kanji),
                child: StubButton(tr.practiceAgain, filled: missed.isEmpty),
              ),
              const SizedBox(height: 12),
              Pressable(
                onTap: () => Navigator.of(context).pop(),
                child: StubButton(tr.practiceBack),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
