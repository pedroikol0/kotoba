import 'dart:math';
import 'package:flutter/material.dart';
import 'package:kippu_kana/kippu_kana.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../celebrate/celebration_page.dart';
import '../celebrate/moment.dart';
import '../settings/app_settings.dart';
import '../study/widgets/card_parts.dart';
import '../study/widgets/ticket.dart';
import 'kana_words.dart';
import 'kana_widgets.dart';

/// What the exam asks.
enum ExamKind { sound, kana, word }

class ExamQuestion {
  const ExamQuestion(this.kind, this.shown, this.choices, this.answer);

  final ExamKind kind;

  /// What is put in front of the student: a kana, a sound or a word.
  final String shown;
  final List<String> choices;
  final String answer;
}

const examLength = 24;
const examPass = 20;

/// A fresh exam: ten kana to read, eight sounds to write as kana and six
/// words to read, in both scripts.
List<ExamQuestion> buildExam([Random? random]) {
  final rnd = random ?? Random();
  final hira = allKana([KanaScript.hiragana], marked: true);
  final kata = allKana([KanaScript.katakana], marked: true);
  final all = [...hira, ...kata];
  final questions = <ExamQuestion>[];

  List<Gana> pick(List<Gana> from, int n) =>
      (from.toList()..shuffle(rnd)).take(n).toList();

  for (final g in [...pick(hira, 5), ...pick(kata, 5)]) {
    final pool = hira.contains(g) ? hira : kata;
    questions.add(
      ExamQuestion(
        ExamKind.sound,
        g.char,
        readingChoices(g, pool, random: rnd),
        g.romaji,
      ),
    );
  }
  for (final g in [...pick(hira, 4), ...pick(kata, 4)]) {
    final others =
        (all.where((o) => o.romaji != g.romaji).toList()..shuffle(rnd))
            .take(5)
            .map((o) => o.char);
    questions.add(
      ExamQuestion(
        ExamKind.kana,
        g.romaji,
        [g.char, ...others]..shuffle(rnd),
        g.char,
      ),
    );
  }
  final words = [
    for (final g in hira)
      if (wordFor(g.char) != null) wordFor(g.char)!,
  ]..shuffle(rnd);
  for (final w in words.take(6)) {
    final wrong = words
        .where((o) => o.romaji != w.romaji)
        .take(3)
        .map((o) => o.romaji);
    questions.add(
      ExamQuestion(
        ExamKind.word,
        w.japanese,
        [w.romaji, ...wrong]..shuffle(rnd),
        w.romaji,
      ),
    );
  }
  return questions..shuffle(rnd);
}

/// The exam that closes the tables: read, write and read words, then pass or
/// go back to the lessons.
class KanaExamPage extends StatefulWidget {
  const KanaExamPage({super.key});

  @override
  State<KanaExamPage> createState() => _KanaExamPageState();
}

class _KanaExamPageState extends State<KanaExamPage> {
  late var _questions = buildExam();
  var _at = 0;
  var _right = 0;

  bool get _over => _at >= _questions.length;

  void _answer(String choice) {
    if (choice == _questions[_at].answer) _right++;
    setState(() => _at++);
    if (_over && _right >= examPass) {
      AppSettings.instance.setKanaExamPassed();
      celebrate(context, Moment.exam('Kana'));
    }
  }

  void _again() => setState(() {
    _questions = buildExam();
    _at = 0;
    _right = 0;
  });

  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Colors.transparent,
    appBar: AppBar(
      title: Text(
        tr.kanaExamTitle.toUpperCase(),
        style: KText.label(color: KColors.ink, size: 13),
      ),
      leading: KIconButton(
        icon: Icons.close,
        onPressed: () => Navigator.of(context).pop(),
      ),
    ),
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 420),
            child: _over ? _result() : _question(_questions[_at]),
          ),
        ),
      ),
    ),
  );

  Widget _question(ExamQuestion q) {
    final prompt = switch (q.kind) {
      ExamKind.sound => tr.kanaExamAskSound,
      ExamKind.kana => tr.kanaExamAskKana(q.shown),
      ExamKind.word => tr.kanaExamAskWord,
    };
    final wide = q.kind == ExamKind.word;
    return Column(
      key: ValueKey(_at),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          tr.kanaExamProgress(_at + 1, _questions.length),
          textAlign: TextAlign.center,
          style: KText.label(color: KColors.inkSoft, size: 11),
        ),
        const SizedBox(height: 14),
        Ticket(
          body: Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
            child: Center(
              child: q.kind == ExamKind.kana
                  ? Text(
                      q.shown,
                      textDirection: TextDirection.ltr,
                      style: KText.mono(size: 48, weight: FontWeight.w700),
                    )
                  : BoldGlyph(q.shown, q.kind == ExamKind.word ? 64 : 120),
            ),
          ),
          stub: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
            child: Text(
              prompt,
              textAlign: TextAlign.center,
              style: KText.serif(
                size: 15,
                color: KColors.inkSoft,
                style: FontStyle.italic,
              ),
            ),
          ),
        ),
        const SizedBox(height: 22),
        GridView.count(
          crossAxisCount: wide ? 2 : 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          padding: const EdgeInsets.only(right: 4, bottom: 4),
          childAspectRatio: wide ? 2.6 : 1.9,
          children: [
            for (final c in q.choices)
              KanaButton(
                c,
                size: q.kind == ExamKind.kana ? 26 : 17,
                onTap: () => _answer(c),
              ),
          ],
        ),
      ],
    );
  }

  Widget _result() {
    final passed = _right >= examPass;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(child: BoldGlyph(passed ? '合格' : '再', 96)),
        const SizedBox(height: 18),
        Text(
          passed
              ? tr.kanaExamPassedText(_right, _questions.length)
              : tr.kanaExamFailedText(_right, _questions.length, examPass),
          textAlign: TextAlign.center,
          style: KText.serif(size: 17, height: 1.45),
        ),
        const SizedBox(height: 28),
        if (!passed) ...[
          KanaButton(
            tr.kanaExamRetry.toUpperCase(),
            filled: true,
            onTap: _again,
          ),
          const SizedBox(height: 10),
        ],
        KanaButton(
          tr.kanaExamDone.toUpperCase(),
          filled: passed,
          onTap: () => Navigator.of(context).pop(),
        ),
      ],
    );
  }
}
