import '../../guide/guide_page.dart';
import '../../settings/app_settings.dart';
import '../../celebrate/celebration_page.dart';
import '../../celebrate/moment.dart';
import '../../notebook/word_sheet.dart';
import '../../notebook/story_text.dart';
import '../../notebook/notebook_repository.dart';
import '../../notebook/glossary.dart';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:kippu_kana/kippu_kana.dart';
import 'package:hive/hive.dart';
import '../../../l10n/locale_controller.dart';
import '../../../theme/app_theme.dart';
import '../modules/module_repository.dart';
import '../modules/quiz.dart';
import '../modules/study_module.dart';
import '../practice/practice_page.dart';
import '../widgets/ticket.dart';
import '../repositories/srs_repository.dart';
import '../../../theme/motion.dart';

/// A module's quiz: one story, six blanks, four options each.
class ModuleQuizPage extends StatefulWidget {
  const ModuleQuizPage({
    super.key,
    required this.modules,
    required this.index,
    required this.repo,
  });

  final List<StudyModule> modules;
  final int index;
  final ModuleRepository repo;

  @override
  State<ModuleQuizPage> createState() => _ModuleQuizPageState();
}

class _ModuleQuizPageState extends State<ModuleQuizPage> {
  late StudyModule _module;
  late int _storyIndex;
  late Story _story;
  late List<QuizQuestion> _questions;
  late List<int?> _chosen;
  int _current = 0;
  bool _revealed = false;
  bool _saved = false;

  @override
  void initState() {
    super.initState();
    _module = widget.modules[widget.index];
    _begin();
  }

  /// Starts a story, moving on to the next one after each attempt.
  void _begin() {
    final last = widget.repo.progress(_module.id).lastStory;
    _storyIndex = (last + 1) % _module.stories.length;
    _story = _module.stories[_storyIndex];
    final pool = widget.repo.poolUpTo(widget.modules, widget.index);
    _questions = buildQuiz(_story, pool, Random());
    _chosen = List.filled(_questions.length, null);
    _current = 0;
    _revealed = false;
    _saved = false;
  }

  bool get _done => _current >= _questions.length;

  int get _score {
    var n = 0;
    for (var i = 0; i < _questions.length; i++) {
      if (_chosen[i] == _questions[i].correct) n++;
    }
    return n;
  }

  void _pick(int option) {
    if (_revealed) return;
    setState(() {
      _chosen[_current] = option;
      _revealed = true;
    });
  }

  Future<void> _next() async {
    setState(() {
      _current++;
      _revealed = false;
    });
    if (_done && !_saved) {
      _saved = true;
      await widget.repo.record(_module.id, _score, _storyIndex);
      await SrsRepository().markStudied(DateTime.now());
      if (!mounted) return;
      setState(() {});
      if (_score < widget.repo.passMark) return;
      final streak = await reachedStreak(
        SrsRepository(),
        Hive.box('srs_meta'),
        DateTime.now(),
      );
      if (!mounted) return;
      await celebrate(
        context,
        streak != null ? Moment.streak(streak) : Moment.quiz(_module.name),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: KColors.ink),
        centerTitle: true,
        actions: const [GuideButton(topic: 'particles', hint: true)],
        title: Text(
          tr.quizTitle(_module.name).toUpperCase(),
          style: KText.mono(
            size: 12,
            weight: FontWeight.w700,
            letterSpacing: 2.5,
          ),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: _done ? _buildResult() : _buildQuestion(),
          ),
        ),
      ),
    );
  }

  // ───────────────────────── question ─────────────────────────

  Widget _buildQuestion() {
    final q = _questions[_current];
    final isLast = _current == _questions.length - 1;
    return ListView(
      key: ValueKey('question-$_current'),
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 48),
      children: [
        // Offered until the first answer: after that it would be peeking.
        if (_current == 0 && !_revealed) ...[
          Pressable(onTap: _review, child: StubButton(tr.practiceReview)),
          const SizedBox(height: 18),
        ],
        Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  for (var i = 0; i < _questions.length; i++)
                    Expanded(
                      child: Container(
                        height: 10,
                        margin: EdgeInsets.only(
                          right: i == _questions.length - 1 ? 0 : 4,
                        ),
                        decoration: BoxDecoration(
                          color: i < _current
                              ? KColors.ink
                              : i == _current
                              ? KColors.inkFaint
                              : KColors.card,
                          border: Border.all(color: KColors.ink, width: 2),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Text(
              '${_current + 1}/${_questions.length}',
              style: KText.mono(size: 12, weight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Text(
          _story.title.toUpperCase(),
          style: KText.label(size: 11, color: KColors.inkSoft),
        ),
        const SizedBox(height: 12),
        _storyCard(),
        const TapWordsHint(),
        const SizedBox(height: 32),
        _prompt(q),
        const SizedBox(height: 18),
        for (var i = 0; i < q.options.length; i++) _option(q, i),
        if (_revealed) ...[
          const SizedBox(height: 14),
          _button((isLast ? tr.seeResult : tr.nextLabel).toUpperCase(), _next),
        ],
      ],
    );
  }

  /// Whether a plain word would give away a blank still to be answered.
  bool _givesAway(String word) {
    final blanks = _story.blanks;
    for (var i = _revealed ? _current + 1 : _current; i < blanks.length; i++) {
      final b = blanks[i];
      if (word == b.reading) return true;
      if (word.runes.any((r) => r >= 0x4E00 && b.word.runes.contains(r))) {
        return true;
      }
    }
    return false;
  }

  /// The story with the current blank highlighted. Answered blanks show their
  /// word; blanks to come are plain. Words can be tapped for their meaning,
  /// except the ones still being asked.
  Widget _storyCard() => Container(
    padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
    decoration: paperDecoration(shadowOffset: 4, radius: 0),
    child: AppSettings.instance.romaji
        ? RubyText(builder: _storyRuby)
        : WordText(builder: _storySpans),
  );

  /// The same story with romaji under every line. A blank only spells out
  /// what it already shows: a reading being asked stays unsaid.
  List<Ruby> _storyRuby() {
    final style = KText.serif(size: 22, height: 1.4);
    var blankNo = -1;
    final out = <Ruby>[];
    for (final s in _story.segments) {
      final b = s.blank;
      if (b == null) {
        for (final w in s.words.isEmpty ? [s.text!] : s.words) {
          out.add(
            rubyWord(
              context,
              w,
              style,
              source: _module.name,
              enabled: s.words.isNotEmpty && !_givesAway(w),
            ),
          );
        }
        continue;
      }
      blankNo++;
      final answered = blankNo < _current || (blankNo == _current && _revealed);
      out.add(
        Ruby(
          _blank(blankNo, b, style, under: rubyPadding.bottom),
          answered || b.type == BlankType.kanji ? toRomaji(b.reading) : '···',
        ),
      );
    }
    return out;
  }

  List<InlineSpan> _storySpans(WordSpans words) {
    var blankNo = -1;
    final spans = <InlineSpan>[];
    final base = KText.serif(size: 22, height: 1.9);

    for (final s in _story.segments) {
      final b = s.blank;
      if (b == null) {
        if (s.words.isEmpty) spans.add(TextSpan(text: s.text, style: base));
        for (final w in s.words) {
          spans.addAll(
            words(w, base, source: _module.name, enabled: !_givesAway(w)),
          );
        }
        continue;
      }
      blankNo++;
      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.middle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: _blank(blankNo, b, base),
          ),
        ),
      );
    }
    return spans;
  }

  /// The box of blank [no]. The line under it takes up the same room as the
  /// words around it, however thick it is.
  Widget _blank(int no, Blank b, TextStyle base, {double? under}) {
    final isCurrent = no == _current;
    final answered = no < _current || (isCurrent && _revealed);
    final correct = _chosen[no] == _questions[no].correct;
    // Kanji blanks hide their kanji until answered.
    final shown = b.type == BlankType.kanji && !answered ? b.reading : b.word;
    final line = answered ? 3.0 : 1.5;
    final asked = isCurrent && !answered;

    return Pressable(
      onTap: answered ? () => _openBlank(b) : null,
      child: Container(
        padding: EdgeInsets.only(
          left: 6,
          right: 6,
          top: 1,
          // The line is part of the room under the word, when one is set.
          bottom: under == null ? 1 : under - (asked ? 0 : line),
        ),
        decoration: BoxDecoration(
          color: asked ? KColors.ink : null,
          border: asked
              ? null
              : Border(
                  bottom: BorderSide(
                    color: answered && !correct
                        ? KColors.inkFaint
                        : KColors.ink,
                    width: line,
                  ),
                ),
        ),
        child: Text(
          shown + (answered && !correct ? ' ✗' : ''),
          style: base.copyWith(
            height: 1.4,
            fontWeight: isCurrent || answered
                ? FontWeight.w700
                : FontWeight.w400,
            color: asked ? KColors.card : null,
            decoration: answered && !correct
                ? TextDecoration.lineThrough
                : null,
          ),
        ),
      ),
    );
  }

  Future<void> _review() => openPractice(context, _module.kanji);

  void _openBlank(Blank b) => showWordSheet(
    context,
    SavedWord(
      word: b.word,
      reading: b.reading,
      meaning: b.gloss,
      source: _module.name,
    ),
  );

  Widget _prompt(QuizQuestion q) {
    final b = q.blank;
    final (label, big, small) = switch (b.type) {
      BlankType.reading => (tr.questionRead.toUpperCase(), b.word, ''),
      BlankType.kanji => (tr.questionWord.toUpperCase(), b.reading, b.gloss),
      BlankType.meaning => (tr.questionMeaning.toUpperCase(), b.word, ''),
    };
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        // A reading to be matched with its word may be spelled out; a word
        // whose reading is the question may not.
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              big,
              style: KText.serif(size: 38, weight: FontWeight.w700, height: 1),
            ),
            if (AppSettings.instance.romaji && b.type == BlankType.kanji)
              Text(
                toRomaji(big),
                style: KText.mono(size: 12, color: KColors.inkSoft),
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: KText.label(size: 11, color: KColors.inkSoft),
                ),
                if (small.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    '“$small”',
                    style: KText.serif(
                      size: 16,
                      color: KColors.inkSoft,
                      style: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _option(QuizQuestion q, int i) {
    final picked = _chosen[_current] == i;
    final isRight = i == q.correct;
    final show = _revealed;
    final filled = show && isRight;
    final wrong = show && picked && !isRight;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Shake(
        count: wrong ? 1 : 0,
        child: Pressable(
          onTap: () => _pick(i),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
            decoration: BoxDecoration(
              color: filled ? KColors.ink : KColors.card,
              border: Border.all(
                color: wrong ? KColors.inkFaint : KColors.ink,
                width: 3,
              ),
              boxShadow: [
                BoxShadow(
                  color: wrong || (show && !isRight)
                      ? KColors.line
                      : KColors.ink,
                  offset: const Offset(3, 3),
                  blurRadius: 0,
                ),
              ],
            ),
            child: Row(
              children: [
                Text(
                  String.fromCharCode(65 + i),
                  style: KText.mono(
                    size: 12,
                    weight: FontWeight.w700,
                    color: filled ? KColors.card : KColors.inkSoft,
                  ),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        q.options[i],
                        style:
                            KText.serif(
                              size: 22,
                              weight: FontWeight.w500,
                              color: filled
                                  ? KColors.card
                                  : wrong
                                  ? KColors.inkFaint
                                  : null,
                              height: 1.2,
                            ).copyWith(
                              decoration: wrong
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                      ),
                      // Kana answers are spelled out on the line below.
                      if (AppSettings.instance.romaji &&
                          q.blank.type == BlankType.reading)
                        Text(
                          toRomaji(q.options[i]),
                          style: KText.mono(
                            size: 12,
                            color: filled
                                ? KColors.card
                                : wrong
                                ? KColors.inkFaint
                                : KColors.inkSoft,
                          ),
                        ),
                    ],
                  ),
                ),
                if (show && isRight)
                  Icon(Icons.check, color: KColors.card, size: 22),
                if (wrong) Icon(Icons.close, color: KColors.inkFaint, size: 22),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _button(String text, VoidCallback onTap, {bool outlined = false}) {
    return Pressable(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 17),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: outlined ? KColors.card : KColors.ink,
          border: Border.all(color: KColors.ink, width: 3),
          boxShadow: [
            BoxShadow(
              color: outlined ? KColors.ink : KColors.inkFaint,
              offset: const Offset(3, 3),
              blurRadius: 0,
            ),
          ],
        ),
        child: Text(
          text,
          style: KText.mono(
            size: 13,
            weight: FontWeight.w700,
            letterSpacing: 3,
            color: outlined ? KColors.ink : KColors.card,
          ),
        ),
      ),
    );
  }

  // ───────────────────────── result ─────────────────────────

  /// The whole story, filled in, with its romaji.
  List<Ruby> _resultRuby() {
    final style = KText.serif(size: 22, height: 1.4);
    return [
      for (final s in _story.segments)
        if (s.blank case final b?)
          rubyWord(
            context,
            b.word,
            style,
            reading: b.reading,
            source: _module.name,
          )
        else
          for (final w in s.words.isEmpty ? [s.text!] : s.words)
            rubyWord(
              context,
              w,
              style,
              source: _module.name,
              enabled: s.words.isNotEmpty,
            ),
    ];
  }

  Widget _buildResult() {
    final score = _score;
    final pass = score >= widget.repo.passMark;
    final isLastModule = widget.index == widget.modules.length - 1;

    return ListView(
      key: ValueKey('result-$_storyIndex'),
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 56),
      children: [
        Container(
          decoration: paperDecoration(shadowOffset: 7, radius: 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                color: KColors.ink,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 12,
                ),
                child: Text(
                  (pass ? tr.modulePassed : tr.notYet).toUpperCase(),
                  style: KText.mono(
                    size: 12,
                    weight: FontWeight.w700,
                    letterSpacing: 3,
                    color: KColors.card,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 26, 22, 26),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$score',
                      style: KText.serif(
                        size: 88,
                        weight: FontWeight.w700,
                        height: 0.9,
                      ),
                    ),
                    Text(
                      ' / ${_questions.length}',
                      style: KText.serif(size: 36, color: KColors.inkSoft),
                    ),
                    const Spacer(),
                    Flexible(
                      child: Text(
                        pass
                            ? isLastModule
                                  ? tr.lastModuleOfLevel
                                  : tr.nextModuleOpen
                            : tr.needToPass(widget.repo.passMark),
                        textAlign: TextAlign.right,
                        style: KText.serif(
                          size: 15,
                          color: KColors.inkSoft,
                          style: FontStyle.italic,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 40),
        KSectionLabel(tr.theStory.toUpperCase()),
        const SizedBox(height: 18),
        if (AppSettings.instance.romaji)
          RubyText(builder: _resultRuby)
        else
          WordText(
            builder: (words) {
              final style = KText.serif(size: 22, height: 1.8);
              return [
                for (final s in _story.segments)
                  if (s.blank case final b?)
                    ...words(
                      b.word,
                      style,
                      reading: b.reading,
                      source: _module.name,
                    )
                  else if (s.words.isEmpty)
                    TextSpan(text: s.text, style: style)
                  else
                    for (final w in s.words)
                      ...words(w, style, source: _module.name),
              ];
            },
          ),
        const TapWordsHint(),
        const SizedBox(height: 16),
        Text(
          _story.translation,
          style: KText.serif(
            size: 16,
            color: KColors.inkSoft,
            style: FontStyle.italic,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 40),
        KSectionLabel(tr.theWords.toUpperCase()),
        const SizedBox(height: 18),
        for (var i = 0; i < _questions.length; i++) _wordRow(i),
        const SizedBox(height: 32),
        Pressable(onTap: _review, child: StubButton(tr.practiceReview)),
        const SizedBox(height: 18),
        _button(
          (pass ? tr.backToModules : tr.tryNewStory).toUpperCase(),
          pass ? () => Navigator.pop(context) : () => setState(_begin),
        ),
        if (!pass) ...[
          const SizedBox(height: 18),
          _button(
            tr.backToModules.toUpperCase(),
            () => Navigator.pop(context),
            outlined: true,
          ),
        ],
      ],
    );
  }

  Widget _wordRow(int i) {
    final b = _questions[i].blank;
    final ok = _chosen[i] == _questions[i].correct;
    return Pressable(
      behavior: HitTestBehavior.opaque,
      onTap: () => _openBlank(b),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: KColors.line, width: 1.5)),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 28,
              child: Icon(
                ok ? Icons.check : Icons.close,
                size: 20,
                color: ok ? KColors.ink : KColors.inkFaint,
              ),
            ),
            SizedBox(
              width: 110,
              child: Text(
                b.word,
                style: KText.serif(size: 22, weight: FontWeight.w700),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${b.reading}  ·  ${toRomaji(b.reading)}',
                    style: KText.serif(size: 16),
                  ),
                  Text(
                    Glossary.of(b.word, b.reading)?.meaning ?? b.gloss,
                    style: KText.serif(
                      size: 14,
                      color: KColors.inkSoft,
                      style: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.bookmark_border, size: 18, color: KColors.inkSoft),
          ],
        ),
      ),
    );
  }
}
