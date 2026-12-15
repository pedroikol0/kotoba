import '../../notebook/save_word_button.dart';
import '../../notebook/notebook_repository.dart';
import '../repositories/kanji_meanings.dart';
import 'dart:math' as math;
import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kippu_srs/kippu_srs.dart';
import '../../../l10n/locale_controller.dart';
import '../../../theme/app_theme.dart';
import '../models/kanji.dart';
import '../pages/kanji_detail_page.dart';
import 'card_parts.dart';
import 'speak_button.dart';
import 'tap_tip.dart';

/// Lets the keyboard reach the card that is on screen.
class FlashcardController {
  _FlashcardState? _card;

  /// Whether the answer side is showing.
  bool get answerShown => _card != null && !_card!._isFront;

  /// Turns the card over.
  void flip() {
    final card = _card;
    if (card == null) return;
    card._flipToRight = true;
    card._flipCard();
  }
}

/// The study card. Front: the kanji, huge and cropped by the frame. Back: a
/// technical sheet whose tear-off strip says which way to throw it: left for
/// "again", right for "good".
class Flashcard extends StatefulWidget {
  final Kanji kanji;
  final VoidCallback? onSwipeUp;
  final VoidCallback? onSwipeDown;
  final void Function(Rating rating)? onRate;

  /// When each answer would bring the card back, e.g. {good: '4d'}.
  final Map<Rating, String> previews;

  /// 'NEW', 'LEARNING', 'REVIEW' ...
  final String phaseLabel;

  /// Vibrate on taps and swipes.
  final bool haptics;

  /// Turn over instantly instead of animating the flip.
  final bool reduceMotion;

  /// Called when the answer side has been shown.
  final VoidCallback? onRevealed;

  final FlashcardController? controller;

  const Flashcard({
    super.key,
    required this.kanji,
    this.onSwipeUp,
    this.onSwipeDown,
    this.onRate,
    this.previews = const {},
    this.phaseLabel = '',
    this.haptics = true,
    this.reduceMotion = false,
    this.onRevealed,
    this.controller,
  });

  @override
  State<Flashcard> createState() => _FlashcardState();
}

class _FlashcardState extends State<Flashcard>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  bool _flipToRight = true;
  bool _isFront = true;
  late final AnimationController _controller;
  late final Animation<double> _animation;

  /// How far the answered card has been pulled aside, and whether a finger
  /// is still on it.
  double _pull = 0;
  bool _pulling = false;

  /// Pulled this far, letting go answers.
  static const _enough = 96.0;

  /// The answer side can be thrown: right for "good", left for "again".
  bool get _throwable => !_isFront && widget.onRate != null;

  @override
  void initState() {
    super.initState();
    // The newest card is the one on screen.
    widget.controller?._card = this;
    _controller = AnimationController(
      vsync: this,
      duration: widget.reduceMotion
          ? const Duration(milliseconds: 1)
          : const Duration(milliseconds: 350),
    );
    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    if (widget.controller?._card == this) widget.controller!._card = null;
    _controller.dispose();
    super.dispose();
  }

  void _flipCard() async {
    if (_controller.isAnimating) return;
    _buzz(heavy: true);
    if (_isFront) {
      await _controller.forward();
    } else {
      await _controller.reverse();
    }
    if (!mounted) return;
    setState(() => _isFront = !_isFront);
    if (!_isFront) widget.onRevealed?.call();
  }

  void _buzz({bool heavy = false}) {
    if (!widget.haptics) return;
    heavy ? HapticFeedback.mediumImpact() : HapticFeedback.lightImpact();
  }

  void _reveal() {
    if (_isFront) {
      _flipToRight = true;
      _flipCard();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      container: true,
      label: _isFront ? tr.cardFrontLabel(widget.kanji.kanji) : null,
      onTap: _isFront ? _reveal : null,
      customSemanticsActions: {
        if (widget.onSwipeUp != null)
          CustomSemanticsAction(label: tr.skipCard): widget.onSwipeUp!,
        if (widget.onSwipeDown != null)
          CustomSemanticsAction(label: tr.undoAnswer): widget.onSwipeDown!,
        // What the throw does, for those who cannot drag.
        if (_throwable) ...{
          CustomSemanticsAction(label: _answerLabel(Rating.again)): () =>
              widget.onRate!(Rating.again),
          CustomSemanticsAction(label: _answerLabel(Rating.good)): () =>
              widget.onRate!(Rating.good),
        },
      },
      child: GestureDetector(
        onHorizontalDragStart: (_) => _pull = 0,
        onHorizontalDragUpdate: (details) {
          if (!_throwable || _controller.isAnimating) return;
          final was = _pull.abs() >= _enough;
          setState(() {
            _pulling = true;
            _pull += details.delta.dx;
          });
          // A tick where letting go starts to count.
          if (was != _pull.abs() >= _enough) _buzz();
        },
        onHorizontalDragCancel: () => setState(() {
          _pulling = false;
          _pull = 0;
        }),
        onHorizontalDragEnd: (details) {
          final velocity = details.primaryVelocity ?? 0;
          if (_throwable) {
            _letGo(velocity);
          } else if (velocity.abs() > 300) {
            _flipToRight = velocity < 0;
            _flipCard();
          }
        },
        onVerticalDragEnd: (details) {
          final velocity = details.primaryVelocity ?? 0;
          if (velocity < -300) {
            _buzz();
            widget.onSwipeUp?.call();
          } else if (velocity > 300) {
            _buzz();
            widget.onSwipeDown?.call();
          }
        },
        onTap: () {
          // A tap turns the card, and turns it back.
          _flipToRight = _isFront;
          _flipCard();
        },
        onTapDown: (_) {
          if (_isFront) setState(() => _isPressed = true);
        },
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedScale(
          duration: const Duration(milliseconds: 100),
          curve: Curves.easeOut,
          scale: _isPressed ? 0.98 : 1.0,
          child: _thrown(
            AnimatedBuilder(
              animation: _animation,
              builder: (context, _) {
                final value = _animation.value;
                final bool isFrontVisible = value <= 0.5;
                final double angle = _flipToRight
                    ? value * math.pi
                    : -value * math.pi;

                return Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.0012)
                    ..rotateY(angle),
                  child: isFrontVisible
                      ? _shell(isFront: true)
                      : Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.identity()
                            ..rotateY(_flipToRight ? math.pi : -math.pi),
                          child: _shell(isFront: false),
                        ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void _letGo(double velocity) {
    final flung = velocity.abs() > 700 && velocity.sign == _pull.sign;
    if (_pull == 0 || (_pull.abs() < _enough && !flung)) {
      setState(() {
        _pulling = false;
        _pull = 0;
      });
      return;
    }
    final good = _pull > 0;
    _buzz(heavy: true);
    setState(() {
      _pulling = false;
      _pull = good ? 520 : -520;
    });
    widget.onRate!(good ? Rating.good : Rating.again);
  }

  /// [card] where the finger has taken it, stamped with what letting go says.
  Widget _thrown(Widget card) => TweenAnimationBuilder<double>(
    tween: Tween(end: _pull),
    duration: _pulling || widget.reduceMotion
        ? Duration.zero
        : const Duration(milliseconds: 320),
    curve: Curves.easeOutBack,
    child: card,
    builder: (context, x, child) {
      final strength = (x.abs() / _enough).clamp(0.0, 1.0);
      final good = x > 0;
      return Transform.translate(
        offset: Offset(x, 0),
        child: Transform.rotate(
          angle: x / 1600,
          alignment: Alignment.bottomCenter,
          child: Stack(
            alignment: Alignment.topCenter,
            clipBehavior: Clip.none,
            children: [
              child!,
              if (strength > 0)
                Positioned(
                  top: 28,
                  child: IgnorePointer(
                    child: Opacity(
                      opacity: strength,
                      child: Transform.rotate(
                        angle: good ? -0.14 : 0.14,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 22,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: good ? KColors.card : KColors.ink,
                            border: Border.all(color: KColors.ink, width: 4),
                          ),
                          child: Text(
                            (good ? tr.ratingGood : tr.ratingAgain)
                                .toUpperCase(),
                            style: KText.mono(
                              size: 24,
                              weight: FontWeight.w700,
                              letterSpacing: 3,
                              color: good ? KColors.ink : KColors.card,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    },
  );

  static const _shadow = 7.0;

  /// Hard frame and shadow shared by both sides.
  Widget _shell({required bool isFront}) {
    final size = MediaQuery.of(context).size;
    final width = math.min(380.0, size.width - 32);
    final height = _cardHeight;

    final card = Container(
      width: width,
      height: height,
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: KColors.card,
        border: Border.all(color: KColors.ink, width: 4),
        boxShadow: [
          BoxShadow(
            color: KColors.ink,
            offset: const Offset(_shadow, _shadow),
            blurRadius: 0,
          ),
        ],
      ),
      child: isFront ? _buildFront(width, height) : _buildBack(),
    );
    // The card clips what it holds, so the right notch, which reaches into the
    // shadow, is painted over it from here.
    final punched = Stack(
      clipBehavior: Clip.none,
      children: [
        card,
        Positioned(
          right: -_shadow,
          bottom: cardFrameWidth + _stripHeight - perforationHeight / 2,
          child: const ShadowNotch(_shadow),
        ),
      ],
    );
    // Below its smallest drawable size the card shrinks as a whole.
    return FittedBox(fit: BoxFit.scaleDown, child: punched);
  }

  /// Height of the tear-off strip: the back's answer area, so the perforation
  /// sits at the same height on both sides of the card.
  double get _stripHeight => _compact ? 126.0 : 170.0;

  /// Same sizes as [_shell]; short phones get a slimmer tear-off strip so the
  /// sheet above it keeps room to read.
  double get _cardHeight =>
      (MediaQuery.of(context).size.height - 170).clamp(420.0, 680.0);
  bool get _compact => _cardHeight < 560;

  String get _plate {
    final k = widget.kanji;
    final code = (k.unicode ?? '').toUpperCase();
    return code.isEmpty ? k.jlpt : '${k.jlpt} · U+$code';
  }

  // ───────────────────────────── front ─────────────────────────────

  Widget _buildFront(double width, double height) {
    final k = widget.kanji;
    // Room for the kanji: below the plates, above the tear-off strip.
    final room = height - 104 - _stripHeight;
    final glyph = math.min(width * 0.8, room * 0.96);

    return Stack(
      children: [
        // Halftone band along the bottom.
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: _stripHeight,
          child: const HalftoneBand(),
        ),
        // The same perforation as on the back, so the card reads as one
        // object: the strip below it is where the answers are torn off.
        Positioned(
          left: 0,
          right: 0,
          bottom: _stripHeight - perforationHeight / 2,
          child: const PerforationLine(),
        ),
        // The kanji, centred in the free space and drawn heavy.
        Positioned(
          left: 0,
          right: 0,
          top: 100,
          bottom: _stripHeight + 8,
          child: Center(child: BoldGlyph(k.kanji, glyph)),
        ),
        PositionedDirectional(start: 16, top: 16, child: PlateBox(_plate)),
        PositionedDirectional(
          start: 16,
          top: 52,
          child: PlateBox(tr.strokeCount(k.strokes).toUpperCase()),
        ),
        if (widget.phaseLabel.isNotEmpty)
          PositionedDirectional(
            end: 0,
            top: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              color: KColors.ink,
              child: Text(
                widget.phaseLabel.toUpperCase(),
                style: KText.mono(
                  size: 13,
                  weight: FontWeight.w700,
                  color: KColors.card,
                  letterSpacing: 3,
                ),
              ),
            ),
          ),
        Positioned(
          left: 0,
          right: 0,
          bottom: (_stripHeight - 36) / 2,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: KColors.card,
                border: Border.all(color: KColors.ink, width: 3),
              ),
              child: Text(
                tr.tapToReveal.toUpperCase(),
                style: KText.mono(
                  size: 12,
                  weight: FontWeight.w700,
                  letterSpacing: 3,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  // ───────────────────────────── back ─────────────────────────────

  Widget _buildBack() {
    final k = widget.kanji;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Header bar: plate, kanji, listen, details.
        Container(
          padding: const EdgeInsets.fromLTRB(18, 10, 8, 10),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: KColors.ink, width: 3)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  _plate,
                  style: KText.mono(size: 11, letterSpacing: 1.5),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Text(k.kanji, style: KText.serif(size: 30, height: 1)),
              const SizedBox(width: 2),
              SpeakButton(k.mainReading),
              IconButton(
                tooltip: tr.detailsAndStrokeOrder,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
                icon: Icon(Icons.more_horiz, color: KColors.ink),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => KanjiDetailPage(kanji: k)),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: LayoutBuilder(
            // Everything must fit without scrolling: on short phones the
            // sheet is scaled down instead.
            builder: (context, c) => Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.topLeft,
                child: SizedBox(
                  width: c.maxWidth - 40,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        k.localMeanings.isEmpty
                            ? '—'
                            : k.localMeanings.first.toUpperCase(),
                        style: KText.serif(
                          size: 46,
                          weight: FontWeight.w700,
                          height: 0.98,
                          letterSpacing: -1,
                        ),
                      ),
                      if (k.localMeanings.length > 1) ...[
                        const SizedBox(height: 10),
                        Text(
                          k.localMeanings.skip(1).take(4).join('  ·  '),
                          style: KText.serif(
                            size: 18,
                            color: KColors.inkSoft,
                            style: FontStyle.italic,
                            height: 1.35,
                          ),
                        ),
                      ],
                      const SizedBox(height: 22),
                      _specRow(
                        tr.labelOn.toUpperCase(),
                        _readings(k.onyomi),
                        help: tr.onDefinition,
                      ),
                      _specRow(
                        tr.labelKun.toUpperCase(),
                        _readings(k.kunyomi),
                        help: tr.kunDefinition,
                      ),
                      _spec(tr.strokesLabel.toUpperCase(), '${k.strokes}'),
                      if (k.words.isNotEmpty)
                        _specRow(
                          tr.wordLabel.toUpperCase(),
                          Wrap(
                            spacing: 14,
                            runSpacing: 6,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              Text(
                                k.words.first.word,
                                style: KText.serif(size: 19, height: 1.3),
                              ),
                              ReadingChip(
                                k.words.first.reading,
                                meaning: k.words.first.meaning,
                              ),
                              SaveWordButton(
                                SavedWord(
                                  word: k.words.first.word,
                                  reading: k.words.first.reading,
                                  meaning: k.words.first.meaning,
                                  source: k.kanji,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        _tearOff(),
      ],
    );
  }

  /// Each reading is its own tappable chip.
  Widget _readings(List<String> items) {
    if (items.isEmpty) return Text('—', style: KText.serif(size: 19));
    return Wrap(
      spacing: 16,
      runSpacing: 6,
      children: [for (final r in items) ReadingChip(r)],
    );
  }

  /// [help] explains the label: it is underlined and shows it on a tap.
  Widget _specRow(String label, Widget value, {String? help}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: KColors.ink, width: 1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 86,
            child: Padding(
              padding: const EdgeInsets.only(top: 6),
              child: _helpFor(
                help,
                Text(
                  label,
                  style:
                      KText.mono(
                        size: 11,
                        letterSpacing: 2,
                        color: KColors.inkSoft,
                      ).copyWith(
                        decoration: help == null
                            ? null
                            : TextDecoration.underline,
                        decorationStyle: TextDecorationStyle.dotted,
                        decorationColor: KColors.inkSoft,
                      ),
                ),
              ),
            ),
          ),
          Expanded(child: value),
        ],
      ),
    );
  }

  Widget _helpFor(String? help, Widget child) => help == null
      ? child
      : Tooltip(
          message: help,
          triggerMode: TooltipTriggerMode.tap,
          showDuration: const Duration(seconds: 8),
          margin: const EdgeInsets.symmetric(horizontal: 28),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(color: KColors.ink),
          textStyle: KText.serif(size: 14, color: KColors.card, height: 1.4),
          child: child,
        );

  Widget _spec(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 9),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: KColors.ink, width: 1)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          SizedBox(
            width: 86,
            child: Text(
              label,
              style: KText.mono(
                size: 11,
                letterSpacing: 2,
                color: KColors.inkSoft,
              ),
            ),
          ),
          Expanded(
            child: Text(value, style: KText.serif(size: 19, height: 1.3)),
          ),
        ],
      ),
    );
  }

  String _answerLabel(Rating rating) {
    final name = rating == Rating.good ? tr.ratingGood : tr.ratingAgain;
    final preview = widget.previews[rating];
    return preview == null ? name : '$name, $preview';
  }

  /// Leans the card towards [rating] and back: a tap on the strip shows the
  /// gesture instead of answering.
  void _nudge(Rating rating) async {
    if (_pulling) return;
    final lean = rating == Rating.good ? 64.0 : -64.0;
    _buzz();
    setState(() => _pull = lean);
    await Future<void>.delayed(const Duration(milliseconds: 380));
    if (mounted && !_pulling && _pull == lean) setState(() => _pull = 0);
  }

  /// Tear-off strip: where each throw leads and when the card comes back.
  Widget _tearOff() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        SizedBox(
          height: _stripHeight,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16,
              vertical: _compact ? 10 : 16,
            ),
            child: Column(
              children: [
                Expanded(
                  // Left and right are where the finger goes, in any language.
                  child: Row(
                    textDirection: TextDirection.ltr,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: _direction(Rating.again)),
                      Container(width: 1, color: KColors.ink),
                      Expanded(child: _direction(Rating.good)),
                    ],
                  ),
                ),
                const SizedBox(height: 6),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    tr.swipeToAnswer.toUpperCase(),
                    style: KText.mono(
                      size: 10,
                      letterSpacing: 2,
                      color: KColors.inkSoft,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const Positioned(
          left: 0,
          right: 0,
          top: -perforationHeight / 2,
          child: PerforationLine(),
        ),
      ],
    );
  }

  Widget _direction(Rating rating) {
    final good = rating == Rating.good;
    final preview = widget.previews[rating];
    return Semantics(
      excludeSemantics: true,
      label: _answerLabel(rating),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _nudge(rating),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  good ? Icons.east : Icons.west,
                  size: 30,
                  color: KColors.ink,
                ),
                const SizedBox(height: 4),
                Text(
                  (good ? tr.ratingGood : tr.ratingAgain).toUpperCase(),
                  style: KText.mono(
                    size: 14,
                    weight: FontWeight.w700,
                    letterSpacing: 2.5,
                  ),
                ),
                if (preview != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    preview,
                    style: KText.mono(size: 12, color: KColors.inkSoft),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
