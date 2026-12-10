import 'kanji_word.dart';
import 'example_sentence.dart';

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

  // Extra data from KANJIDIC2 (may be absent)
  final int? grade; // Japanese school grade
  final int? freq; // newspaper frequency rank (1 = most common)
  final String? unicode; // hex code point, e.g. 65E5
  final List<String> strokePaths; // KanjiVG SVG path data, in writing order

  final String mainReading;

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
    this.grade,
    this.freq,
    this.unicode,
    this.strokePaths = const [],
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
      words:
          (json['words'] as List<dynamic>?)
              ?.map((e) => KanjiWord.fromJson(e))
              .toList() ??
          [],
      examples:
          (json['examples'] as List<dynamic>?)
              ?.map((e) => ExampleSentence.fromJson(e))
              .toList() ??
          [],
      mnemonic: json['mnemonic'],
      grade: json['grade'] as int?,
      freq: json['freq'] as int?,
      unicode: json['unicode'] as String?,
      strokePaths: List<String>.from(json['stroke_paths'] ?? const []),
      mainReading: json['main_reading'] ?? '',
    );
  }
}
