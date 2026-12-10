import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/kanji.dart';
import 'package:kotoba_srs/kotoba_srs.dart';
import 'speak_button.dart';
import '../pages/kanji_detail_page.dart';
import '../../../theme/app_theme.dart';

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

    if (mounted) {
      setState(() {
        _isFront = !_isFront;
      });
    }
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
        HapticFeedback.selectionClick();
        setState(() => _isPressed = true);
      },
      onTapUp: (_) => setState(() => _isPressed = false),
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeOut,
        scale: _isPressed ? 0.96 : 1.0,
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, _) {
            final value = _animation.value;
            final bool isFrontVisible = value <= 0.5;
            final double angle = _flipToRight
                ? value * math.pi
                : -value * math.pi;
            final lift = 1.0 + (math.sin(value * math.pi) * 0.5);

            return Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.0012)
                ..rotateY(angle),
              child: isFrontVisible
                  ? _buildCardSide(isFront: true, lift: lift)
                  : Transform(
                      alignment: Alignment.center,
                      transform: Matrix4.identity()
                        ..rotateY(_flipToRight ? math.pi : -math.pi),
                      child: _buildCardSide(isFront: false, lift: lift),
                    ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildCardSide({required bool isFront, double lift = 1.0}) {
    final size = MediaQuery.of(context).size;
    final width = math.min(360.0, size.width - 40);
    final height = math.min(700.0, size.height - 150);
    final levelColor = KColors.level(widget.kanji.jlpt);
    final backColor = Color.lerp(levelColor, KColors.card, 0.55)!;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: isFront ? KColors.card : backColor,
        borderRadius: BorderRadius.circular(kr(24)),
        border: Border.all(color: KColors.borderColor, width: kt.border),
        boxShadow: [
          BoxShadow(
            color: KColors.shadow,
            offset: Offset(
              (kt.shadowOff + 2) * lift,
              (kt.shadowOff + 2) * lift,
            ),
            blurRadius: 0,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(kr(16)),
            border: Border.all(
              color: KColors.ink.withValues(alpha: 0.10),
              width: 1,
            ),
          ),
          padding: const EdgeInsets.all(18),
          child: isFront ? _buildFront(levelColor) : _buildBack(),
        ),
      ),
    );
  }

  Widget _buildFront(Color levelColor) {
    final k = widget.kanji;
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                KSticker(k.jlpt, color: levelColor, size: 12),
                if (widget.phaseLabel.isNotEmpty) ...[
                  const SizedBox(width: 8),
                  Text(
                    widget.phaseLabel.toLowerCase(),
                    style: KText.serif(
                      size: 13,
                      color: KColors.vermilion,
                      style: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
            Text(
              '${k.strokes} ${k.strokes == 1 ? 'stroke' : 'strokes'}',
              style: KText.serif(
                size: 13,
                color: KColors.inkFaint,
                style: FontStyle.italic,
              ),
            ),
          ],
        ),
        Expanded(
          child: Center(
            child: SizedBox(
              width: 240,
              height: 240,
              child: CustomPaint(
                painter: _GuidePainter(),
                child: Center(
                  child: Text(
                    k.kanji,
                    style: KText.serif(
                      size: 150,
                      weight: FontWeight.w500,
                      height: 1,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Text(
          'tap to reveal  ·  swipe up skip  ·  down undo',
          style: KText.serif(
            size: 12,
            color: KColors.inkFaint,
            style: FontStyle.italic,
          ),
        ),
      ],
    );
  }

  Widget _buildBack() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildKanjiHeader(),
                      IconButton(
                        padding: EdgeInsets.zero,
                        constraints: const BoxConstraints(),
                        icon: Icon(Icons.more_horiz, color: KColors.inkSoft),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) =>
                                  KanjiDetailPage(kanji: widget.kanji),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _divider(),
                  _sectionTitle('MEANING'),
                  const SizedBox(height: 8),
                  _buildMeanings(),
                  const Spacer(),
                  _divider(),
                  _sectionTitle('READINGS'),
                  const SizedBox(height: 8),
                  _buildReadings(),
                  const SizedBox(height: 22),
                  _buildRatingButtons(),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _divider() => Padding(
    padding: const EdgeInsets.symmetric(vertical: 14),
    child: Divider(height: 1, color: KColors.ink.withValues(alpha: 0.14)),
  );

  Widget _buildKanjiHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          widget.kanji.kanji,
          style: KText.serif(size: 60, weight: FontWeight.w500, height: 1.1),
        ),
        const SizedBox(width: 12),
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            widget.kanji.mainReading,
            style: KText.serif(
              size: 22,
              color: KColors.inkSoft,
              style: FontStyle.italic,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: SpeakButton(widget.kanji.mainReading),
        ),
      ],
    );
  }

  Widget _sectionTitle(String title) {
    return Text(title, style: KText.label());
  }

  Widget _buildMeanings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widget.kanji.meanings.map((meaning) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 4),
          child: Text(
            meaning,
            style: KText.serif(size: 24, weight: FontWeight.w500),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildReadings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.kanji.onyomi.join(' ・ '),
          style: KText.serif(size: 22, weight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        Text(widget.kanji.kunyomi.join(' ・ '), style: KText.serif(size: 22)),
      ],
    );
  }

  Widget _buildRatingButtons() {
    Widget button(Rating r, String label, Color color) =>
        Expanded(child: _ratingButton(label, r, color));
    return Row(
      children: [
        button(Rating.again, 'AGAIN', KColors.again),
        const SizedBox(width: 6),
        button(Rating.hard, 'HARD', KColors.hard),
        const SizedBox(width: 6),
        button(Rating.good, 'GOOD', KColors.good),
        const SizedBox(width: 6),
        button(Rating.easy, 'EASY', KColors.easy),
      ],
    );
  }

  Widget _ratingButton(String text, Rating rating, Color color) {
    final preview = widget.previews[rating];
    return SizedBox(
      height: 54,
      child: GestureDetector(
        onTap: () {
          HapticFeedback.mediumImpact();
          widget.onRate?.call(rating);
        },
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: KColors.ink.withValues(alpha: 0.22),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: KColors.shadow,
                offset: const Offset(2, 2),
                blurRadius: 0,
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(text, style: KText.label(color: KColors.ink, size: 9.5)),
              if (preview != null) ...[
                const SizedBox(height: 3),
                Text(
                  preview,
                  style: KText.serif(
                    size: 12,
                    color: KColors.inkSoft,
                    style: FontStyle.italic,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Calligraphy-practice guide: a square with dashed cross lines.
class _GuidePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = KColors.line
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    canvas.drawRRect(
      RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(6)),
      paint,
    );

    const dash = 6.0, gap = 6.0;
    final mid = Offset(size.width / 2, size.height / 2);
    for (double x = 0; x < size.width; x += dash + gap) {
      canvas.drawLine(
        Offset(x, mid.dy),
        Offset(math.min(x + dash, size.width), mid.dy),
        paint,
      );
    }
    for (double y = 0; y < size.height; y += dash + gap) {
      canvas.drawLine(
        Offset(mid.dx, y),
        Offset(mid.dx, math.min(y + dash, size.height)),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
