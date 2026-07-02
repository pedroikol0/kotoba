import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/flashcard_data.dart';

class Flashcard extends StatefulWidget {
  final FlashcardData data;

  const Flashcard({
    super.key,
    required this.data,
  });

  @override
  State<Flashcard> createState() => _FlashcardState();
}

class _FlashcardState extends State<Flashcard>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;
  bool _flipToRight = true;
  double _dragStartX = 0;
  bool _isFront = true;
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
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

    HapticFeedback.mediumImpact(); // Physical feedback

    if (_isFront) {
      await _controller.forward();
    } else {
      await _controller.reverse();
    }

    setState(() {
      _isFront = !_isFront;
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onHorizontalDragStart: (details) {
        _dragStartX = details.globalPosition.dx;
      },
      onHorizontalDragEnd: (details) {
        final velocity = details.primaryVelocity ?? 0;

        if (velocity.abs() > 300) {
          _flipToRight = velocity < 0;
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
                      transform: Matrix4.identity()..rotateY(_flipToRight ?  math.pi : -math.pi),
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
      width: 340,
      height: 650,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28), // Slightly rounder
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
            color: Colors.black.withOpacity(0.15),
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

  // =======================
  // FRONT
  // =======================

  Widget _buildFront() {
    return Center(
      child: Text(
        widget.data.kanji,
        style: const TextStyle(
          fontSize: 120,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // =======================
  // BACK
  // =======================

  Widget _buildBack() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        _buildKanji(),
        const SizedBox(height: 18),
        const Divider(
          color: Colors.white24,
          height: 40,
          thickness: 1.1,
        ),
        _buildJlpt(),
        const SizedBox(height: 18),
        _sectionTitle("MEANING"),
        _buildMeanings(),
        const Spacer(),
        const Divider(
          color: Colors.white24,
          height: 40,
          thickness: 1,
        ),
        _sectionTitle("READINGS"),
        _buildReadings(),
      ],
    );
  }

  Widget _buildKanji() {
    return Text(
      widget.data.kanji,
      style: const TextStyle(
        fontSize: 62,
        fontWeight: FontWeight.w500,
        color: Colors.white,
      ),
    );
  }

  Widget _buildJlpt() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: Colors.white10,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        "JLPT ${widget.data.jlpt}",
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
      children: widget.data.meanings.map((meaning) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text(
            meaning,
            style: const TextStyle(
              fontSize: 22,
              color: Colors.white70,
            ),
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
          widget.data.onyomi.join(" ・ "),
          style: const TextStyle(
            fontSize: 24,
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 14),
        Text(
          widget.data.kunyomi.join(" ・ "),
          style: const TextStyle(
            fontSize: 24,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}
