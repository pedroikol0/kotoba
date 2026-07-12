import 'kanji_word.dart';
import 'example_sentence.dart';
import '../enums/study_rating.dart';

class Kanji {
  final String kanji;
  final List<String> meanings;
  final List<String> onyomi;
  final List<String> kunyomi;
  final int strokes;
  final String jlpt;
  final String radical;
  final List<KanjiWord> words;
  final List<ExampleSentence> examples;
  final String? mnemonic;

  // Study V1 Attributes
  final String mainReading;
  int priority; // Used as a persistent difficulty score
  int reviewCount;
  StudyRating? lastRating;

  Kanji({
    required this.kanji,
    required this.meanings,
    required this.onyomi,
    required this.kunyomi,
    required this.strokes,
    required this.jlpt,
    required this.radical,
    this.words = const [],
    this.examples = const [],
    this.mnemonic,
    this.lastRating,
    this.reviewCount = 0,
    this.priority = 100,
    required this.mainReading,
  });

  factory Kanji.fromJson(Map<String, dynamic> json) {
    return Kanji(
      kanji: json['kanji'] ?? '',
      meanings: List<String>.from(json['meanings'] ?? []),
      onyomi: List<String>.from(json['onyomi'] ?? []),
      kunyomi: List<String>.from(json['kunyomi'] ?? []),
      strokes: json['strokes'] is int ? json['strokes'] : 0,
      jlpt: json['jlpt'] ?? 'N5',
      radical: json['radical'] ?? '',
      words: (json['words'] as List<dynamic>?)
              ?.map((e) => KanjiWord.fromJson(e))
              .toList() ??
          [],
      examples: (json['examples'] as List<dynamic>?)
              ?.map((e) => ExampleSentence.fromJson(e))
              .toList() ??
          [],
      mnemonic: json['mnemonic'],
      mainReading: json['main_reading'] ?? '',
      priority: json['priority'] ?? 100,
      reviewCount: json['reviewCount'] ?? 0,
    );
  }
}
