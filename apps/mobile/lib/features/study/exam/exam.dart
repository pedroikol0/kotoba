import 'dart:convert';
import 'dart:math';

/// The four parts of a level exam, in the order they are asked, with how many
/// questions each one has.
enum ExamSection {
  reading(12),
  writing(10),
  context(8),
  passage(5);

  const ExamSection(this.size);
  final int size;
}

/// A question of the bank. The options come shuffled from [buildExam].
class ExamQuestion {
  const ExamQuestion({
    required this.section,
    required this.sentence,
    required this.options,
    required this.correct,
    this.passage = '',
  });

  final ExamSection section;

  /// The sentence, with 【】 around the word asked about; for a passage, the
  /// question about it.
  final String sentence;
  final String passage;
  final List<String> options;
  final int correct;

  String get answer => options[correct];

  static final _marked = RegExp('【(.+?)】');

  /// The kanji this question tests (not the ones merely in its sentence).
  Set<String> get kanji {
    final tested = switch (section) {
      ExamSection.reading => _marked.firstMatch(sentence)?[1] ?? '',
      ExamSection.writing || ExamSection.context => answer,
      ExamSection.passage => '',
    };
    return {
      for (final c in tested.split(''))
        if (c.compareTo('一') >= 0 && c.compareTo('鿿') <= 0) c,
    };
  }
}

/// Every question of one level. Much bigger than one exam, so that trying
/// again brings different ones.
class ExamBank {
  const ExamBank(this.questions);

  /// The first option of each entry is the right one.
  final List<ExamQuestion> questions;

  factory ExamBank.parse(String raw) {
    final json = jsonDecode(raw) as Map<String, dynamic>;
    return ExamBank([
      for (final section in ExamSection.values)
        for (final q in json[section.name] as List)
          ExamQuestion(
            section: section,
            sentence: q['s'] as String,
            passage: q['p'] as String? ?? '',
            options: [q['a'] as String, ...List<String>.from(q['w'] as List)],
            correct: 0,
          ),
    ]);
  }
}

/// Draws one exam from [bank], section by section.
List<ExamQuestion> buildExam(ExamBank bank, Random random) => [
  for (final section in ExamSection.values)
    ...((bank.questions.where((q) => q.section == section).toList()
          ..shuffle(random))
        .take(section.size)
        .map((q) {
          final options = List.of(q.options)..shuffle(random);
          return ExamQuestion(
            section: q.section,
            sentence: q.sentence,
            passage: q.passage,
            options: options,
            correct: options.indexOf(q.answer),
          );
        })),
];

/// How an exam went.
class ExamResult {
  ExamResult(this.questions, List<int?> chosen)
    : wrong = [
        for (var i = 0; i < questions.length; i++)
          if (chosen[i] != questions[i].correct) questions[i],
      ];

  final List<ExamQuestion> questions;
  final List<ExamQuestion> wrong;

  /// Share of all the questions needed to pass.
  static const passShare = 0.8;

  /// Share of each section needed too: no part can be skipped entirely.
  static const sectionShare = 0.5;

  int get total => questions.length;
  int get score => total - wrong.length;

  int totalIn(ExamSection s) => questions.where((q) => q.section == s).length;
  int scoreIn(ExamSection s) =>
      totalIn(s) - wrong.where((q) => q.section == s).length;

  bool get passed =>
      score >= total * passShare &&
      ExamSection.values.every((s) => scoreIn(s) >= totalIn(s) * sectionShare);

  /// The kanji of the questions answered wrong.
  Set<String> get missed => {for (final q in wrong) ...q.kanji};
}
