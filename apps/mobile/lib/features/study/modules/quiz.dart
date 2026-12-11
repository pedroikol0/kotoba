import 'dart:math';
import 'study_module.dart';

class QuizQuestion {
  const QuizQuestion({
    required this.blank,
    required this.options,
    required this.correct,
  });

  final Blank blank;
  final List<String> options;

  /// Index into [options] of the right answer.
  final int correct;

  String get answer => options[correct];
}

/// One question per blank of [story]. Wrong options are borrowed from the
/// other words of [pool] (every blank of this module and the earlier ones),
/// so they look like the real thing.
List<QuizQuestion> buildQuiz(Story story, List<Blank> pool, Random rng) {
  return [for (final b in story.blanks) _question(b, pool, rng)];
}

QuizQuestion _question(Blank b, List<Blank> pool, Random rng) {
  late final String answer;
  late final Iterable<String> candidates;

  switch (b.type) {
    case BlankType.reading:
      answer = b.reading;
      // Skip other readings of the very same word: they may also be right.
      candidates = pool.where((o) => o.word != b.word).map((o) => o.reading);
    case BlankType.kanji:
      answer = b.word;
      // Skip words read the same way: they would be right too.
      candidates = pool
          .where((o) => o.reading != b.reading && o.word != b.word)
          .map((o) => o.word);
    case BlankType.meaning:
      answer = b.gloss;
      candidates = pool.where((o) => o.word != b.word).map((o) => o.gloss);
  }

  final distinct = candidates.where((c) => c != answer).toSet().toList()
    ..shuffle(rng);
  // Prefer wrong options of a similar length so the right one doesn't stand out.
  distinct.sort(
    (a, c) => (a.length - answer.length).abs().compareTo(
      (c.length - answer.length).abs(),
    ),
  );
  final wrong = distinct.take(3).toList();

  final options = [answer, ...wrong]..shuffle(rng);
  return QuizQuestion(
    blank: b,
    options: options,
    correct: options.indexOf(answer),
  );
}
