class KanjiWord {
  final String word;

  final String reading;

  final String meaning;

  const KanjiWord({
    required this.word,
    required this.reading,
    required this.meaning,
  });

  factory KanjiWord.fromJson(Map<String, dynamic> json) {
    return KanjiWord(
      word: json['word'],
      reading: json['reading'],
      meaning: json['meaning'],
    );
  }
}
