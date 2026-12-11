class ExampleSentence {
  final String japanese;
  final String reading; // plain hiragana reading ('' if unknown)
  final String translation;
  final int? tatoebaId; // Tatoeba sentence id, for credit/linking
  final String? furigana; // e.g. "[俺|おれ]が[場所|ば|しょ]" (for future ruby text)

  const ExampleSentence({
    required this.japanese,
    required this.reading,
    required this.translation,
    this.tatoebaId,
    this.furigana,
  });

  factory ExampleSentence.fromJson(Map<String, dynamic> json) {
    return ExampleSentence(
      japanese: json['japanese'],
      reading: json['reading'] ?? '',
      translation: json['translation'],
      tatoebaId: json['id'] as int?,
      furigana: json['furigana'] as String?,
    );
  }
}
