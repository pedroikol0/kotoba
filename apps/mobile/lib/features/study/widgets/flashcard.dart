import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:kotoba_srs/kotoba_srs.dart';
import '../../../theme/app_theme.dart';
import '../models/kanji.dart';
import '../pages/kanji_detail_page.dart';
import 'speak_button.dart';
import 'tap_tip.dart';

/// The study card. Front: the kanji, huge and cropped by the frame. Back: a
/// technical sheet with a tear-off strip holding the four answers.
class Flashcard extends StatefulWidget {
  final Kanji kanji;
  final VoidCallback? onSwipeUp;
  final VoidCallback? onSwipeDown;
  final void Function(Rating rating)? onRate;

  /// When each answer would bring the card back, e.g. {good: '4d'}.
  final Map<Rating, String> previews;

  /// 'NEW', 'LEARNING', 'REVIEW' ...
  final String phaseLabel;

  const Flashcard({
    super.key,
    required this.kanji,
    this.onSwipeUp,
    this.onSwipeDown,
    this.onRate,
    this.previews = const {},
    this.phaseLabel = '',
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

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _animation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _flipCard() async {
    if (_controller.isAnimating) return;
    HapticFeedback.mediumImpact();
    if (_isFront) {
      await _controller.forward();
    } else {
      await _controller.reverse();
    }
    if (mounted) setState(() => _isFront = !_isFront);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragEnd: (details) {
        final velocity = details.primaryVelocity ?? 0;
        if (velocity.abs() > 300) {
          _flipToRight = velocity < 0;
          _flipCard();
        }
      },
      onVerticalDragEnd: (details) {
        final velocity = details.primaryVelocity ?? 0;
        if (velocity < -300) {
          HapticFeedback.lightImpact();
          widget.onSwipeUp?.call();
        } else if (velocity > 300) {
          HapticFeedback.lightImpact();
          widget.onSwipeDown?.call();
        }
      },
      onTap: () {
        // A tap reveals the answer (swiping sideways also works).
        if (_isFront) {
          _flipToRight = true;
          _flipCard();
        }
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
        child: AnimatedBuilder(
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
    );
  }

  /// Hard frame and shadow shared by both sides.
  Widget _shell({required bool isFront}) {
    final size = MediaQuery.of(context).size;
    final width = math.min(380.0, size.width - 32);
    final height = math.min(680.0, size.height - 170);

    return Container(
      width: width,
      height: height,
      clipBehavior: Clip.hardEdge,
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
      child: isFront ? _buildFront(width, height) : _buildBack(),
    );
  }

  String get _plate {
    final k = widget.kanji;
    final code = (k.unicode ?? '').toUpperCase();
    return code.isEmpty ? k.jlpt : '${k.jlpt} · U+$code';
  }

  // ───────────────────────────── front ─────────────────────────────

  Widget _buildFront(double width, double height) {
    final k = widget.kanji;
    // Room for the kanji: below the plates, above the halftone band.
    final room = height - 104 - 118;
    final glyph = math.min(width * 0.8, room * 0.96);

    return Stack(
      children: [
        // Halftone band along the bottom.
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: 118,
          child: CustomPaint(painter: _HalftonePainter()),
        ),
        // The kanji, centred in the free space and drawn heavy.
        Positioned(
          left: 0,
          right: 0,
          top: 100,
          bottom: 118,
          child: Center(child: _BoldGlyph(k.kanji, glyph)),
        ),
        Positioned(left: 16, top: 16, child: _plateBox(_plate)),
        Positioned(
          left: 16,
          top: 52,
          child: _plateBox(
            '${k.strokes} ${k.strokes == 1 ? 'STROKE' : 'STROKES'}',
          ),
        ),
        if (widget.phaseLabel.isNotEmpty)
          Positioned(
            right: 0,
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
          bottom: 38,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: KColors.card,
                border: Border.all(color: KColors.ink, width: 3),
              ),
              child: Text(
                'TAP TO REVEAL',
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

  Widget _plateBox(String text) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      color: KColors.card,
      border: Border.all(color: KColors.ink, width: 2),
    ),
    child: Text(
      text,
      style: KText.mono(size: 11, weight: FontWeight.w500, letterSpacing: 1.5),
    ),
  );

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
                tooltip: 'Details and stroke order',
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
                        k.meanings.isEmpty
                            ? '—'
                            : k.meanings.first.toUpperCase(),
                        style: KText.serif(
                          size: 46,
                          weight: FontWeight.w700,
                          height: 0.98,
                          letterSpacing: -1,
                        ),
                      ),
                      if (k.meanings.length > 1) ...[
                        const SizedBox(height: 10),
                        Text(
                          k.meanings.skip(1).take(4).join('  ·  '),
                          style: KText.serif(
                            size: 18,
                            color: KColors.inkSoft,
                            style: FontStyle.italic,
                            height: 1.35,
                          ),
                        ),
                      ],
                      const SizedBox(height: 22),
                      _specRow('ON', _readings(k.onyomi)),
                      _specRow('KUN', _readings(k.kunyomi)),
                      _spec('STROKES', '${k.strokes}'),
                      if (k.words.isNotEmpty)
                        _specRow(
                          'WORD',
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

  Widget _specRow(String label, Widget value) {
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
              child: Text(
                label,
                style: KText.mono(
                  size: 11,
                  letterSpacing: 2,
                  color: KColors.inkSoft,
                ),
              ),
            ),
          ),
          Expanded(child: value),
        ],
      ),
    );
  }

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

  /// Tear-off strip with the four answers, split by a dashed perforation.
  Widget _tearOff() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(child: _answer('AGAIN', Rating.again)),
                  const SizedBox(width: 12),
                  Expanded(child: _answer('HARD', Rating.hard)),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(child: _answer('GOOD', Rating.good)),
                  const SizedBox(width: 12),
                  Expanded(child: _answer('EASY', Rating.easy)),
                ],
              ),
            ],
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          height: 3,
          child: CustomPaint(painter: _PerforationPainter()),
        ),
        Positioned(left: -10, top: -10, child: _notch()),
        Positioned(right: -10, top: -10, child: _notch()),
      ],
    );
  }

  Widget _notch() => Container(
    width: 20,
    height: 20,
    decoration: BoxDecoration(
      color: KColors.paper,
      shape: BoxShape.circle,
      border: Border.all(color: KColors.ink, width: 3),
    ),
  );

  Widget _answer(String label, Rating rating) {
    final dark = rating == Rating.again;
    final fg = dark ? KColors.card : KColors.ink;
    final preview = widget.previews[rating];
    return GestureDetector(
      onTap: () {
        HapticFeedback.mediumImpact();
        widget.onRate?.call(rating);
      },
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          color: dark ? KColors.ink : KColors.card,
          border: Border.all(color: KColors.ink, width: 3),
          boxShadow: [
            BoxShadow(
              color: KColors.ink,
              offset: const Offset(3, 3),
              blurRadius: 0,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              label,
              style: KText.mono(
                size: 12,
                weight: FontWeight.w700,
                letterSpacing: 2.5,
                color: fg,
              ),
            ),
            if (preview != null) ...[
              const SizedBox(height: 3),
              Text(
                preview,
                style: KText.mono(
                  size: 12,
                  color: dark ? KColors.card : KColors.inkSoft,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// A kanji drawn heavier than the font's boldest weight: the glyph is filled
/// and also stroked with the same ink.
class _BoldGlyph extends StatelessWidget {
  final String text;
  final double size;
  const _BoldGlyph(this.text, this.size);

  @override
  Widget build(BuildContext context) {
    final outline = TextStyle(
      fontFamily: 'ShipporiMincho',
      fontFamilyFallback: const ['Hiragino Mincho ProN', 'Yu Mincho', 'serif'],
      fontSize: size,
      fontWeight: FontWeight.w700,
      height: 1,
      foreground: Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = size * 0.035
        ..strokeJoin = StrokeJoin.round
        ..color = KColors.ink,
    );
    return Stack(
      alignment: Alignment.center,
      children: [
        Text(text, style: outline),
        Text(
          text,
          style: KText.serif(size: size, weight: FontWeight.w700, height: 1),
        ),
      ],
    );
  }
}

/// Grid of black dots, like a photocopied halftone.
class _HalftonePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = KColors.ink;
    const step = 7.0;
    for (double y = step / 2; y < size.height; y += step) {
      // Dots grow toward the bottom edge.
      final t = y / size.height;
      final r = 0.6 + t * 2.0;
      final offset = ((y / step).floor().isEven) ? 0.0 : step / 2;
      for (double x = step / 2 + offset; x < size.width; x += step) {
        canvas.drawCircle(Offset(x, y), r, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Dashed horizontal perforation line.
class _PerforationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = KColors.ink
      ..strokeWidth = 3;
    const dash = 9.0, gap = 7.0;
    for (double x = 0; x < size.width; x += dash + gap) {
      canvas.drawLine(
        Offset(x, size.height / 2),
        Offset(math.min(x + dash, size.width), size.height / 2),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
