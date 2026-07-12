import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/kanji.dart';
import '../enums/study_rating.dart';
import '../pages/kanji_detail_page.dart';

class Flashcard extends StatefulWidget {
  final Kanji kanji;
  final VoidCallback? onSwipeUp;
  final VoidCallback? onSwipeDown;
  final void Function(StudyRating rating)? onRate;

  const Flashcard({
    super.key,
    required this.kanji,
    this.onSwipeUp,
    this.onSwipeDown,
    this.onRate,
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
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeInOut,
      ),
    );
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
            final double angle = _flipToRight ? value * math.pi : -value * math.pi;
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
    return Container(
      width: 360,
      height: 700,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isFront
              ? [Colors.white, const Color(0xFFF9F9F9)]
              : [const Color(0xFF6D6D6B), const Color(0xFF4A4A48)],
        ),
        border: Border.all(
          color: isFront ? const Color(0xFFE5E5E5) : Colors.white10,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 30 * lift,
            offset: Offset(0, 12 * lift),
            spreadRadius: -2,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: isFront ? _buildFront() : _buildBack(),
      ),
    );
  }

  Widget _buildFront() {
    return Center(
      child: Text(
        widget.kanji.kanji,
        style: const TextStyle(
          fontSize: 120,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildBack() {
    return Column(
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
              icon: const Icon(Icons.more_horiz, color: Colors.white38),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => KanjiDetailPage(kanji: widget.kanji),
                  ),
                );
              },
            ),
          ],
        ),
        const SizedBox(height: 18),
        const Divider(color: Colors.white24, height: 40, thickness: 1.1),
        _buildJlptBadge(),
        const SizedBox(height: 18),
        _sectionTitle("MEANING"),
        _buildMeanings(),
        const Spacer(),
        const Divider(color: Colors.white24, height: 40, thickness: 1),
        _sectionTitle("READINGS"),
        _buildReadings(),
        const SizedBox(height: 30),
        _buildRatingButtons(),
      ],
    );
  }

  Widget _buildKanjiHeader() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          widget.kanji.kanji,
          style: const TextStyle(
            fontSize: 62,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        const SizedBox(width: 12),
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Text(
            "(${widget.kanji.mainReading})",
            style: const TextStyle(
              fontSize: 24,
              color: Colors.white38,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildJlptBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        "JLPT ${widget.kanji.jlpt}",
        style: const TextStyle(
          color: Colors.white70,
          fontSize: 13,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 12,
        letterSpacing: 2.5,
        color: Colors.white30,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _buildMeanings() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: widget.kanji.meanings.map((meaning) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(
            meaning,
            style: const TextStyle(fontSize: 22, color: Colors.white70),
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
          widget.kanji.onyomi.join(" ・ "),
          style: const TextStyle(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          widget.kanji.kunyomi.join(" ・ "),
          style: const TextStyle(fontSize: 24, color: Colors.white),
        ),
      ],
    );
  }

  Widget _buildRatingButtons() {
    return Row(
      children: [
        Expanded(child: _ratingButton("HARD", StudyRating.hard)),
        const SizedBox(width: 7),
        Expanded(child: _ratingButton("MEDIUM", StudyRating.medium)),
        const SizedBox(width: 7),
        Expanded(child: _ratingButton("EASY", StudyRating.easy)),
      ],
    );
  }

  Widget _ratingButton(String text, StudyRating rating) {
    return SizedBox(
      height: 42,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () async {
            HapticFeedback.mediumImpact();
            widget.onRate?.call(rating);
          },
          child: Ink(
            decoration: BoxDecoration(
              color: const Color(0xFF5A5A58),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white10, width: 1),
              boxShadow: const [
                BoxShadow(color: Colors.black26, blurRadius: 3, offset: Offset(0, 1)),
              ],
            ),
            child: Center(
              child: Text(
                text,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.4,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
