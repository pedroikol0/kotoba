import 'package:flutter/material.dart';
import 'package:kotoba_srs/kotoba_srs.dart';
import '../../../theme/app_theme.dart';
import '../controllers/study_controller.dart';
import '../format.dart';
import '../models/kanji.dart';
import '../repositories/kanji_repository.dart';
import '../repositories/srs_repository.dart';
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

  void _rate(Rating r) {
    _forward = true;
    _c.rate(r);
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
    CardPhase.newCard => 'new',
    CardPhase.learning => 'learning',
    CardPhase.review => 'review',
    CardPhase.relearning => 'relearning',
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(
          widget.level == null ? 'TODAY' : 'JLPT ${widget.level}',
          style: KText.label(color: KColors.ink, size: 13),
        ),
        leading: KIconButton(
          icon: Icons.arrow_back,
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          if (_c.canUndo && !_c.isFinished)
            IconButton(
              tooltip: 'Undo last answer',
              icon: Icon(Icons.undo, color: KColors.inkSoft, size: 20),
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
    if (_c.isFinished) return _Finished(controller: _c);

    final kanji = _c.current!;
    final card = _c.currentCard!;
    final previews = _c.previews!;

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
              layoutBuilder: (current, previous) => Stack(
                alignment: Alignment.center,
                children: [...previous, ?current],
              ),
              child: Flashcard(
                key: ValueKey(_cardKey(kanji, card)),
                kanji: kanji,
                phaseLabel: _phaseLabel(card.phase),
                previews: {
                  for (final e in previews.entries)
                    e.key: shortDuration(e.value),
                },
                onSwipeUp: _skip,
                onSwipeDown: _c.canUndo ? _undo : null,
                onRate: _rate,
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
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
      padding: const EdgeInsets.fromLTRB(28, 4, 28, 12),
      child: Column(
        children: [
          Container(
            height: 6,
            decoration: BoxDecoration(
              color: KColors.line.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(3),
            ),
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: fraction.clamp(0.0, 1.0),
              child: Container(
                decoration: BoxDecoration(
                  color: KColors.vermilion,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '$remaining left',
              style: KText.serif(
                size: 13,
                color: KColors.inkSoft,
                style: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Finished extends StatelessWidget {
  final StudyController controller;
  const _Finished({required this.controller});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final next = controller.nextDue();
    final empty = controller.wasEmpty;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Container(
            padding: const EdgeInsets.fromLTRB(28, 32, 28, 28),
            decoration: paperDecoration(radius: 24, shadowOffset: 5),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Transform.rotate(
                  angle: -0.05,
                  child: Container(
                    width: 64,
                    height: 64,
                    alignment: Alignment.center,
                    decoration: paperDecoration(
                      color: KColors.vermilion,
                      radius: 10,
                      shadowOffset: 3,
                      borderColor: KColors.vermilion,
                    ),
                    child: Text(
                      empty ? '休' : '完',
                      style: KText.serif(size: 36, color: KColors.card),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Text(
                  empty ? 'Nothing due.' : 'Session complete.',
                  style: KText.serif(size: 28, weight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                if (!empty)
                  Text(
                    '${controller.answered} answers'
                    '${controller.newStarted > 0 ? '  ·  ${controller.newStarted} new kanji' : ''}',
                    style: KText.serif(
                      size: 15,
                      color: KColors.inkSoft,
                      style: FontStyle.italic,
                    ),
                  ),
                const SizedBox(height: 6),
                Text(
                  next == null
                      ? 'Nothing is scheduled yet.'
                      : 'Next review ${whenLabel(next, now)}.',
                  style: KText.serif(
                    size: 15,
                    color: KColors.inkSoft,
                    style: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 26),
                GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    alignment: Alignment.center,
                    decoration: paperDecoration(
                      color: KColors.vermilion,
                      radius: 28,
                      shadowOffset: 3,
                      borderColor: KColors.vermilion,
                    ),
                    child: Text(
                      'BACK TO SHELVES',
                      style: KText.label(color: KColors.card, size: 11),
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
}
