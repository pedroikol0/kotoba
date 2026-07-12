import 'package:flutter/material.dart';
import '../repositories/kanji_repository.dart';
import '../widgets/flashcard.dart';
import '../controllers/study_controller.dart';

class FlashcardDemoPage extends StatefulWidget {
  final String jlptLevel;

  const FlashcardDemoPage({
    super.key,
    this.jlptLevel = "N5",
  });

  @override
  State<FlashcardDemoPage> createState() => _FlashcardDemoPageState();
}

class _FlashcardDemoPageState extends State<FlashcardDemoPage> {
  late final StudyController _controller;
  bool _isMovingForward = true;

  @override
  void initState() {
    super.initState();
    _controller = StudyController(KanjiRepository());
    _controller.addListener(_onControllerUpdate);
    _controller.load(widget.jlptLevel);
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

  void _goNext() {
    setState(() => _isMovingForward = true);
    _controller.next();
  }

  void _goBack() {
    setState(() => _isMovingForward = false);
    _controller.previous();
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
      return Scaffold(
        appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),
        body: const Center(child: Text("No kanjis found for this level")),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF6F5F2),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "JLPT ${widget.jlptLevel}",
          style: const TextStyle(color: Colors.grey, fontSize: 16, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.grey, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  switchInCurve: Curves.easeOutCubic,
                  switchOutCurve: Curves.easeInCubic,
                  transitionBuilder: (Widget child, Animation<double> animation) {
                    final forwardOffset = Tween<Offset>(
                      begin: const Offset(0.0, 1.2),
                      end: Offset.zero,
                    ).animate(animation);

                    final backOffset = Tween<Offset>(
                      begin: const Offset(0.0, -1.2),
                      end: Offset.zero,
                    ).animate(animation);

                    final outForwardOffset = Tween<Offset>(
                      begin: const Offset(0.0, -1.2),
                      end: Offset.zero,
                    ).animate(animation);

                    final outBackOffset = Tween<Offset>(
                      begin: const Offset(0.0, 1.2),
                      end: Offset.zero,
                    ).animate(animation);

                    if (child.key == ValueKey(currentKanji.kanji)) {
                      return SlideTransition(
                        position: _isMovingForward ? forwardOffset : backOffset,
                        child: child,
                      );
                    } else {
                      return SlideTransition(
                        position: _isMovingForward ? outForwardOffset : outBackOffset,
                        child: child,
                      );
                    }
                  },
                  layoutBuilder: (Widget? currentChild, List<Widget> previousChildren) {
                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        ...previousChildren,
                        if (currentChild != null) currentChild,
                      ],
                    );
                  },
                  child: Flashcard(
                    key: ValueKey(currentKanji.kanji),
                    kanji: currentKanji,
                    onSwipeUp: _goNext,
                    onSwipeDown: _goBack,
                    onRate: (rating) {
                      _controller.rateCurrent(rating);
                      _goNext();
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
