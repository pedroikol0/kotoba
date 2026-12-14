import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:hive_flutter/hive_flutter.dart';
import '../../../l10n/locale_controller.dart';
import '../../../theme/app_theme.dart';
import '../../../theme/motion.dart';
import '../../settings/app_settings.dart';
import '../exam/exam_page.dart';
import '../exam/exam_repository.dart';
import '../format.dart';
import '../models/kanji.dart';
import '../modules/module_repository.dart';
import '../modules/session_planner.dart';
import '../modules/study_module.dart';
import '../practice/practice_page.dart';
import '../repositories/kanji_repository.dart';
import '../repositories/srs_repository.dart';
import '../widgets/ticket.dart';
import 'module_quiz_page.dart';
import 'study_page.dart';

/// How many kanji a group has in a level that has no modules.
const _slice = 10;

/// What a level's page is drawn from. Only N5 has modules; the quizzes and
/// the locks of every level hang on them.
class _Level {
  const _Level(this.kanji, this.modules);
  final List<Kanji> kanji;
  final List<StudyModule> modules;
}

/// One level: carry on where you stopped, choose what to study, and prove
/// what you already know.
class ModulesPage extends StatefulWidget {
  const ModulesPage({super.key, this.level = 'N5'});
  final String level;

  @override
  State<ModulesPage> createState() => _ModulesPageState();
}

class _ModulesPageState extends State<ModulesPage> {
  late final ModuleRepository _repo = ModuleRepository(
    loadAsset: rootBundle.loadString,
  );
  late final Future<_Level> _data = _load();

  /// Lets you open any quiz right away, to try them out.
  bool _testMode = false;

  bool get _hasModules => widget.level == 'N5';
  bool get _hasExam => widget.level != 'N1';

  Future<_Level> _load() async => _Level(
    await KanjiRepository().loadJLPT(widget.level),
    await _repo.load(),
  );

  Future<void> _push(Widget page) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        iconTheme: IconThemeData(color: KColors.ink),
        title: Text(
          tr.jlptLevel(widget.level).toUpperCase(),
          style: KText.mono(
            size: 13,
            weight: FontWeight.w700,
            letterSpacing: 3,
          ),
        ),
      ),
      body: SafeArea(
        child: FutureBuilder<_Level>(
          future: _data,
          builder: (context, snap) {
            if (snap.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Text(
                    tr.loadErrorBody,
                    textAlign: TextAlign.center,
                    style: KText.serif(size: 16),
                  ),
                ),
              );
            }
            final data = snap.data;
            if (data == null) {
              return Center(
                child: CircularProgressIndicator(color: KColors.ink),
              );
            }
            return ListenableBuilder(
              listenable: Listenable.merge([
                Hive.box('srs_cards').listenable(),
                Hive.box('srs_meta').listenable(),
              ]),
              builder: (context, _) => _page(data),
            );
          },
        ),
      ),
    );
  }

  /// The kanji in the groups they are shown in.
  List<List<Kanji>> _groups(_Level data) {
    if (_hasModules && data.modules.isNotEmpty) {
      final byChar = {for (final k in data.kanji) k.kanji: k};
      return [
        for (final m in data.modules) [for (final c in m.kanji) ?byChar[c]],
      ];
    }
    return [
      for (var i = 0; i < data.kanji.length; i += _slice)
        data.kanji.sublist(i, (i + _slice).clamp(0, data.kanji.length)),
    ];
  }

  Widget _page(_Level data) {
    final srs = SrsRepository();
    final skipped = srs.skipped;
    final groups = _groups(data);
    final modules = _hasModules ? data.modules : const <StudyModule>[];
    // The levels above N5 open with its last quiz, or once started.
    final levelLocked =
        !_hasModules &&
        data.modules.isNotEmpty &&
        !_repo.allPassed(data.modules) &&
        srs.seenAmong(data.kanji.map((k) => k.kanji)) == 0;

    bool locked(int i) =>
        levelLocked ||
        (modules.isNotEmpty && !_testMode && !_repo.isUnlocked(modules, i));

    // What can be gone over again: ticked, open and already met.
    final review = [
      for (var i = 0; i < groups.length; i++)
        if (!locked(i))
          for (final k in groups[i])
            if (!skipped.contains(k.kanji) && srs.seenAmong([k.kanji]) > 0) k,
    ];

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(20, 12, 22, 56),
          itemCount: groups.length + 2,
          itemBuilder: (context, i) {
            if (i == 0) return _header(data, review);
            if (i == groups.length + 1) return _footer(data);
            final n = i - 1;
            return _GroupCard(
              name: modules.isEmpty ? tr.practiceGroup(n + 1) : modules[n].name,
              number: n + 1,
              kanji: groups[n],
              skipped: skipped,
              seen: srs.seenAmong(groups[n].map((k) => k.kanji)),
              passed:
                  modules.isNotEmpty && _repo.progress(modules[n].id).passed,
              locked: locked(n),
              quiz: modules.isEmpty ? null : _quiz(modules, n, locked(n), srs),
            );
          },
        ),
      ),
    );
  }

  /// The one button: today's work, or another look when there is none.
  Widget _header(_Level data, List<Kanji> review) {
    final settings = AppSettings.instance;
    final plan = planSession(
      kanji: {widget.level: data.kanji},
      modules: data.modules,
      repo: _repo,
      srs: SrsRepository(),
      newPerDay: settings.newPerDay,
      maxReviews: settings.maxReviews,
      now: DateTime.now(),
    );
    final again = !plan.hasWork && review.isNotEmpty;
    final note = plan.hasWork
        ? tr.levelDue(plan.reviews.length, plan.fresh.length)
        : again
        ? tr.levelReview(review.length)
        : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Pressable(
          key: const ValueKey('level-study'),
          onTap: () => _push(
            again
                ? PracticePage(kanji: review)
                : StudyPage(level: widget.level),
          ),
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
            decoration: framed(filled: true, shadow: 0),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tr.studyLevelKanji(widget.level).toUpperCase(),
                        style: KText.mono(
                          size: 15,
                          weight: FontWeight.w700,
                          letterSpacing: 3,
                          color: KColors.card,
                        ),
                      ),
                      if (note != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          note,
                          style: KText.serif(
                            size: 14,
                            color: KColors.card,
                            style: FontStyle.italic,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Icon(Icons.arrow_forward, color: KColors.card, size: 26),
              ],
            ),
          ),
        ),
        const SizedBox(height: 32),
        KSectionLabel(tr.modulesTitle.toUpperCase()),
        const SizedBox(height: 12),
        Text(
          tr.levelHint,
          style: KText.serif(
            size: 15,
            color: KColors.inkSoft,
            style: FontStyle.italic,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  /// The quiz of module [i], open to whoever already knows it.
  Widget _quiz(
    List<StudyModule> modules,
    int i,
    bool locked,
    SrsRepository srs,
  ) {
    if (locked) {
      return _Note(
        i == 0 ? '' : tr.lockedPassFirst(modules[i - 1].name).toUpperCase(),
      );
    }
    final progress = _repo.progress(modules[i].id);
    final learned = srs.seenAmong(modules[i].kanji) >= modules[i].kanji.length;
    final filled = learned && !progress.passed;
    final label = progress.passed
        ? tr.quizPassed(progress.best)
        : progress.attempts > 0
        ? tr.quizBest(progress.best, _repo.passMark)
        : learned
        ? tr.quizTake(_repo.passMark)
        : tr.quizKnow;
    final color = filled ? KColors.card : KColors.ink;
    return Pressable(
      key: ValueKey('quiz-$i'),
      onTap: () =>
          _push(ModuleQuizPage(modules: modules, index: i, repo: _repo)),
      child: Container(
        color: filled ? KColors.ink : KColors.card,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label.toUpperCase(),
                style: KText.mono(
                  size: 11,
                  weight: FontWeight.w700,
                  letterSpacing: 2,
                  color: color,
                ),
              ),
            ),
            Icon(Icons.arrow_forward, size: 20, color: color),
          ],
        ),
      ),
    );
  }

  /// The exam that skips the whole level, under everything else.
  Widget _footer(_Level data) {
    final exams = ExamRepository();
    final done =
        !_hasExam ||
        exams.passed(widget.level) ||
        (_hasModules &&
            data.modules.isNotEmpty &&
            _repo.allPassed(data.modules));
    final now = DateTime.now();
    final retry = done ? null : exams.retryAt(widget.level, now);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!done) ...[
          const SizedBox(height: 10),
          if (retry != null)
            Text(
              tr.examCooldown(whenLabel(retry, now)),
              style: KText.serif(
                size: 15,
                color: KColors.inkSoft,
                style: FontStyle.italic,
              ),
            )
          else
            Pressable(
              key: const ValueKey('level-exam'),
              onTap: () => _push(
                ExamPage(
                  level: widget.level,
                  modules: data.modules,
                  repo: _repo,
                ),
              ),
              child: StubButton(tr.examEntry(widget.level)),
            ),
        ],
        // A development tool: it opens locked quizzes and erases results,
        // so it is not in release builds.
        if (kDebugMode && _hasModules) ...[
          const SizedBox(height: 24),
          _testToggle(),
        ],
      ],
    );
  }

  Widget _testToggle() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        border: Border.all(color: KColors.ink, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Pressable(
            onTap: () => setState(() => _testMode = !_testMode),
            child: Row(
              children: [
                _Box(_testMode),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    tr.testModeBanner.toUpperCase(),
                    style: KText.mono(
                      size: 11,
                      weight: FontWeight.w700,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_testMode) ...[
            const SizedBox(height: 14),
            Pressable(
              onTap: () async {
                await _repo.resetProgress();
                if (mounted) setState(() {});
              },
              child: Text(
                tr.resetQuizResults.toUpperCase(),
                style: KText.mono(
                  size: 11,
                  letterSpacing: 1.5,
                  color: KColors.inkSoft,
                ).copyWith(decoration: TextDecoration.underline),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// A square check box: ticked, partly, or not.
class _Box extends StatelessWidget {
  const _Box(this.value);

  /// Null means only part of it.
  final bool? value;

  @override
  Widget build(BuildContext context) => AnimatedContainer(
    duration: const Duration(milliseconds: 140),
    width: 26,
    height: 26,
    decoration: BoxDecoration(
      color: value == false ? KColors.card : KColors.ink,
      border: Border.all(color: KColors.ink, width: 2.5),
    ),
    child: value == false
        ? null
        : Icon(
            value == null ? Icons.remove : Icons.check,
            size: 18,
            color: KColors.card,
          ),
  );
}

class _Note extends StatelessWidget {
  const _Note(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 15),
    child: Text(
      text,
      style: KText.mono(size: 11, letterSpacing: 2, color: KColors.inkSoft),
    ),
  );
}

/// A module, or a slice of a level: its kanji, each one ticked or left out.
class _GroupCard extends StatelessWidget {
  const _GroupCard({
    required this.name,
    required this.number,
    required this.kanji,
    required this.skipped,
    required this.seen,
    required this.passed,
    required this.locked,
    this.quiz,
  });

  final String name;
  final int number, seen;
  final List<Kanji> kanji;
  final Set<String> skipped;
  final bool passed, locked;

  /// The foot of a module's card.
  final Widget? quiz;

  @override
  Widget build(BuildContext context) {
    final chars = [for (final k in kanji) k.kanji];
    final ticked = chars.where((c) => !skipped.contains(c)).length;
    final all = ticked == chars.length;

    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Opacity(
        opacity: locked ? 0.45 : 1,
        child: Container(
          decoration: framed(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // The name ticks or clears the whole group.
              Semantics(
                button: true,
                checked: all,
                child: Pressable(
                  key: ValueKey('group-$number'),
                  onTap: locked
                      ? null
                      : () => SrsRepository().setStudied(chars, !all),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 10),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            name,
                            style: KText.serif(
                              size: 20,
                              weight: FontWeight.w700,
                            ),
                          ),
                        ),
                        if (passed) ...[
                          Icon(Icons.verified, color: KColors.ink, size: 22),
                          const SizedBox(width: 10),
                        ],
                        _Box(
                          all
                              ? true
                              : ticked == 0
                              ? false
                              : null,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
                child: Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [for (final k in kanji) _chip(k.kanji)],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                child: Text(
                  tr.kanjiLearned(seen, kanji.length).toUpperCase(),
                  style: KText.mono(
                    size: 10,
                    letterSpacing: 1.5,
                    color: KColors.inkSoft,
                  ),
                ),
              ),
              if (quiz case final quiz?) ...[
                Container(height: 2.5, color: KColors.ink),
                quiz,
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _chip(String kanji) {
    final on = !skipped.contains(kanji);
    return Semantics(
      button: true,
      selected: on,
      child: Pressable(
        key: ValueKey('chip-$kanji'),
        onTap: locked ? null : () => SrsRepository().setStudied([kanji], !on),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 140),
          width: 46,
          height: 46,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: on ? KColors.ink : KColors.card,
            border: Border.all(color: KColors.ink, width: 2),
          ),
          child: Text(
            kanji,
            textScaler: TextScaler.noScaling,
            style: KText.serif(
              size: 25,
              color: on ? KColors.card : KColors.ink,
              height: 1.1,
            ),
          ),
        ),
      ),
    );
  }
}
