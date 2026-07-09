import 'package:flutter/material.dart';
import '../repositories/kanji_repository.dart';
import '../widgets/flashcard.dart';
import '../controllers/study_controller.dart';

class FlashcardDemoPage extends StatefulWidget {
  const FlashcardDemoPage({super.key});

  @override
  State<FlashcardDemoPage> createState() => _FlashcardDemoPageState();
}

class _FlashcardDemoPageState extends State<FlashcardDemoPage> {
  late final StudyController _controller;

  @override
  void initState() {
    super.initState();
    _controller = StudyController(KanjiRepository());
    
    _controller.addListener(_onControllerUpdate);
    _controller.load("N5");
  }

  void _onControllerUpdate() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerUpdate);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_controller.isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF6D6D6B)),
        ),
      );
    }

    final currentKanji = _controller.current;

    if (currentKanji == null) {
      return const Scaffold(
        body: Center(
          child: Text("No kanjis found"),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF6F5F2),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // AnimatedSwitcher gives a smooth transition when the Kanji changes
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              child: Flashcard(
                key: ValueKey(currentKanji.kanji),
                kanji: currentKanji,

                onSwipeUp: () {
                  _controller.next();
                },
                onRate: (rating) {
                  _controller.rateCurrent(rating);
                  _controller.next();
                },
              ),
            ),
            const SizedBox(height: 30),
            const Text(
              "↑ swipe up for next card",
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFFCDC5BF),
                fontWeight: FontWeight.w600,
                letterSpacing: 1.2,
              ),
            ),
            Text(
              "${_controller.currentIndex + 1} / ${_controller.totalCards}",
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFFCDC5BF),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
