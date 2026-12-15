import '../../notebook/content_text.dart';

class KanjiWord {
  final String word;

  final String reading;

  /// In the language of the interface when the app has it, else English.
  String get meaning => ContentText.of(_meaning);
  final String _meaning;

  const KanjiWord({
    required this.word,
    required this.reading,
    required this._meaning,
  });

  factory KanjiWord.fromJson(Map<String, dynamic> json) {
    return KanjiWord(
      word: json['word'],
      reading: json['reading'],
      meaning: json['meaning'],
    );
  }
}
