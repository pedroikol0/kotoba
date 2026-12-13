import 'package:flutter/material.dart';
import 'package:kotoba_srs/kotoba_srs.dart';
import '../../../theme/app_theme.dart';
import '../../../l10n/locale_controller.dart';
import '../../settings/app_settings.dart';
import '../controllers/study_controller.dart';
import '../format.dart';
import '../models/kanji.dart';
import '../repositories/kanji_repository.dart';
import '../repositories/srs_repository.dart';
import '../speech.dart';
import '../widgets/flashcard.dart';

/// A study session. [level] limits it to one JLPT level; null is "Today":
/// everything that is due, plus new kanji up to the daily limit.
class StudyPage extends StatefulWidget {
  final String? level;

  const StudyPage({super.key, this.level});

  @override
  State<StudyPage> createState() => _StudyPageState();
}

class _StudyPageState extends State<StudyPage> {
  late final StudyController _c;
  bool _forward = true;
  final _prefs = AppSettings.instance;

  @override
  void initState() {
    super.initState();
    _c = StudyController(KanjiRepository(), SrsRepository());
    _c.addListener(_onUpdate);
    _c.start(level: widget.level);
  }

  void _onUpdate() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _c.removeListener(_onUpdate);
    _c.dispose();
    super.dispose();
  }

  void _rate(Rating r, Kanji kanji, SrsCard card) {
    _forward = true;
    _c.rate(r, kanji: kanji.kanji, card: card);
  }

  void _skip() {
    _forward = true;
    _c.skip();
  }

  void _undo() {
    _forward = false;
    _c.undo();
  }

  String _phaseLabel(CardPhase p) => switch (p) {
    CardPhase.newCard => tr.phaseNew,
    CardPhase.learning => tr.phaseLearning,
    CardPhase.review => tr.phaseReview,
    CardPhase.relearning => tr.phaseRelearning,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(
          (widget.level == null ? tr.today : tr.jlptLevel(widget.level!))
              .toUpperCase(),
          style: KText.label(color: KColors.ink, size: 13),
        ),
        leading: KIconButton(
          icon: Icons.arrow_back,
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          if (_c.canUndo && !_c.isFinished)
            IconButton(
              tooltip: tr.undoLastAnswer,
              icon: Icon(Icons.undo, color: KColors.ink, size: 22),
              onPressed: _undo,
            ),
        ],
      ),
      body: _body(),
    );
  }

  Widget _body() {
    if (_c.isLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: KColors.vermilion,
          strokeWidth: 3,
        ),
      );
    }
    if (_c.isFinished) {
      return _Finished(
        controller: _c,
        onRetry: () => _c.start(level: widget.level),
      );
    }

    final kanji = _c.current!;
    final card = _c.currentCard!;
    final previews = _c.previews!;

    // A phone on its side has little height to spare.
    final short = MediaQuery.sizeOf(context).height < 500;
    return Column(
      children: [
        _Progress(answered: _c.answered, remaining: _c.remaining),
        Expanded(
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 450),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, animation) {
                final entering = child.key == ValueKey(_cardKey(kanji, card));
                final from = entering
                    ? Offset(0, _forward ? 1.2 : -1.2)
                    : Offset(0, _forward ? -1.2 : 1.2);
                return SlideTransition(
                  position: Tween<Offset>(
                    begin: from,
                    end: Offset.zero,
                  ).animate(animation),
                  child: child,
                );
              },
              // A card on its way out must not take another tap. Every child
              // is wrapped the same way so that none loses its state.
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
              child: Flashcard(
                key: ValueKey(_cardKey(kanji, card)),
                kanji: kanji,
                phaseLabel: _phaseLabel(card.phase),
                previews: _prefs.showIntervals
                    ? {
                        for (final e in previews.entries)
                          e.key: shortDuration(e.value),
                      }
                    : const {},
                haptics: _prefs.haptics,
                reduceMotion: _prefs.reduceMotion,
                onRevealed: _prefs.autoPlay
                    ? () => Speech.instance.speak(kanji.mainReading)
                    : null,
                onSwipeUp: _skip,
                onSwipeDown: _c.canUndo ? _undo : null,
                onRate: (r) => _rate(r, kanji, card),
              ),
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: short ? 6 : 22),
          child: Text(
            _prefs.showHints && !short ? tr.gestureHint.toUpperCase() : '',
            style: KText.mono(
              size: 11,
              letterSpacing: 2,
              color: KColors.inkFaint,
            ),
          ),
        ),
      ],
    );
  }

  String _cardKey(Kanji kanji, SrsCard card) =>
      '${kanji.kanji}-${card.reps}-${card.phase.name}';
}

class _Progress extends StatelessWidget {
  final int answered;
  final int remaining;
  const _Progress({required this.answered, required this.remaining});

  @override
  Widget build(BuildContext context) {
    final total = answered + remaining;
    final fraction = total == 0 ? 0.0 : answered / total;
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 8, 28, 22),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 14,
              decoration: BoxDecoration(
                border: Border.all(color: KColors.ink, width: 2.5),
              ),
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: fraction.clamp(0.0, 1.0),
                child: Container(color: KColors.ink),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Text(
            tr.remainingLeft(remaining).toUpperCase(),
            style: KText.mono(
              size: 12,
              weight: FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _Finished extends StatelessWidget {
  final StudyController controller;
  final VoidCallback onRetry;
  const _Finished({required this.controller, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final next = controller.nextDue();
    final empty = controller.wasEmpty;
    final failed = controller.loadFailed;

    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(28),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: Container(
            decoration: BoxDecoration(
              color: KColors.card,
              border: Border.all(color: KColors.ink, width: 4),
              boxShadow: [
                BoxShadow(
                  color: KColors.ink,
                  offset: const Offset(7, 7),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  color: KColors.ink,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 12,
                  ),
                  child: Text(
                    (failed
                            ? tr.loadErrorTitle
                            : empty
                            ? tr.nothingDue
                            : tr.sessionComplete)
                        .toUpperCase(),
                    style: KText.mono(
                      size: 12,
                      weight: FontWeight.w700,
                      letterSpacing: 3,
                      color: KColors.card,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 30, 22, 8),
                  child: Text(
                    failed
                        ? '!'
                        : empty
                        ? '休'
                        : '完',
                    style: KText.serif(
                      size: 96,
                      weight: FontWeight.w700,
                      height: 1,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 8, 22, 4),
                  child: Column(
                    children: [
                      if (failed)
                        Text(
                          tr.loadErrorBody,
                          textAlign: TextAlign.center,
                          style: KText.serif(
                            size: 15,
                            color: KColors.inkSoft,
                            style: FontStyle.italic,
                            height: 1.35,
                          ),
                        )
                      else ...[
                        if (!empty)
                          _row(
                            tr.answersLabel.toUpperCase(),
                            tr.answeredSummary(
                              controller.answered,
                              controller.newStarted,
                            ),
                          ),
                        if (controller.lockedNote != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 14, bottom: 4),
                            child: Text(
                              controller.lockedNote!,
                              style: KText.serif(
                                size: 15,
                                color: KColors.inkSoft,
                                style: FontStyle.italic,
                                height: 1.35,
                              ),
                            ),
                          ),
                        _row(
                          tr.nextLabel.toUpperCase(),
                          next == null
                              ? tr.nothingScheduled
                              : whenLabel(next, now),
                        ),
                      ],
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(22),
                  child: GestureDetector(
                    onTap: failed ? onRetry : () => Navigator.of(context).pop(),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: KColors.ink,
                        border: Border.all(color: KColors.ink, width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: KColors.inkFaint,
                            offset: const Offset(3, 3),
                            blurRadius: 0,
                          ),
                        ],
                      ),
                      child: Text(
                        (failed ? tr.tryAgain : tr.backToShelves).toUpperCase(),
                        style: KText.mono(
                          size: 12,
                          weight: FontWeight.w700,
                          letterSpacing: 3,
                          color: KColors.card,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _row(String label, String value) => Container(
    padding: const EdgeInsets.symmetric(vertical: 11),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: KColors.ink, width: 1)),
    ),
    child: Row(
      children: [
        SizedBox(
          width: 100,
          child: Text(
            label,
            style: KText.mono(
              size: 11,
              letterSpacing: 2,
              color: KColors.inkSoft,
            ),
          ),
        ),
        Expanded(child: Text(value, style: KText.serif(size: 18))),
      ],
    ),
  );
}
