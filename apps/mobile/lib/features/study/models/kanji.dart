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

  StudyRating? lastRating;

  int reviewCount;

  double priority;

  int correctStreak;

  DateTime? lastReview;

  DateTime? nextReview;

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
    this.correctStreak = 0,
    this.lastReview,
    this.nextReview,
  });

  factory Kanji.fromJson(Map<String, dynamic> json) {
    return Kanji(
      kanji: json['kanji'],
      meanings: List<String>.from(json['meanings']),
      onyomi: List<String>.from(json['onyomi']),
      kunyomi: List<String>.from(json['kunyomi']),
      strokes: json['strokes'],
      jlpt: json['jlpt'],
      radical: json['radical'],
      words: (json['words'] as List<dynamic>)
          .map((e) => KanjiWord.fromJson(e))
          .toList(),
      examples: (json['examples'] as List<dynamic>)
          .map((e) => ExampleSentence.fromJson(e))
          .toList(),
      mnemonic: json['mnemonic'],
    );
  }
}