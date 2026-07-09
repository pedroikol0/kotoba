class ExampleSentence {
  final String japanese;
  final String reading;
  final String translation;

  const ExampleSentence({
    required this.japanese,
    required this.reading,
    required this.translation,
  });

  factory ExampleSentence.fromJson(Map<String, dynamic> json) {
    return ExampleSentence(
      japanese: json['japanese'],
      reading: json['reading'],
      translation: json['translation'],
    );
  }
}