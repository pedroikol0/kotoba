class FlashcardData {
  final String kanji;

  final List<String> meanings;

  final List<String> onyomi;

  final List<String> kunyomi;

  final int strokes;

  final String jlpt;

  const FlashcardData({
    required this.kanji,
    required this.meanings,
    required this.onyomi,
    required this.kunyomi,
    required this.strokes,
    required this.jlpt,
  });
}