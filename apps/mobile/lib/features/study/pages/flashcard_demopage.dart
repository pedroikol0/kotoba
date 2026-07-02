import 'package:flutter/material.dart';

import '../models/flashcard_data.dart';
import '../widgets/flashcard.dart';

class FlashcardDemoPage extends StatelessWidget {
  const FlashcardDemoPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final demoCard = FlashcardData(
      kanji: '学',
      meanings: [
        'study',
        'learning',
        'knowledge',
      ],
      onyomi: [
        'ガク',
      ],
      kunyomi: [
        'まなぶ',
      ],
      strokes: 8,
      jlpt: 'N5',
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF6F5F2),


      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flashcard(
              data: demoCard,
            ),

            const SizedBox(height: 20),

            const Text(
              "<  swipe  >",
              style: TextStyle(
                fontSize: 14,
                color: Color(0xFFCDC5BF),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}