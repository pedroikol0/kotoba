import 'package:flutter/foundation.dart' show kDebugMode;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:hive_flutter/hive_flutter.dart';
import '../../../l10n/locale_controller.dart';
import '../../../theme/app_theme.dart';
import '../exam/exam_page.dart';
import '../exam/exam_repository.dart';
import '../format.dart';
import '../modules/module_repository.dart';
import '../modules/study_module.dart';
import '../repositories/srs_repository.dart';
import 'module_quiz_page.dart';
import '../widgets/ticket.dart';
import 'study_page.dart';

/// The modules of one level. Learn a module's kanji, pass its quiz, and the
/// next module opens.
class ModulesPage extends StatefulWidget {
  const ModulesPage({super.key, this.level = 'N5'});
  final String level;

  @override
  State<ModulesPage> createState() => _ModulesPageState();
}

class _ModulesPageState extends State<ModulesPage> {
  late final ModuleRepository _repo = ModuleRepository(
    loadAsset: rootBundle.loadString,
    level: widget.level,
  );
  late final Future<List<StudyModule>> _modules = _repo.load();

  /// Lets you open any quiz right away, to try them out.
  bool _testMode = false;

  Future<void> _openQuiz(List<StudyModule> modules, int index) async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            ModuleQuizPage(modules: modules, index: index, repo: _repo),
      ),
    );
    if (mounted) setState(() {});
  }

  /// Skip the level by passing its exam. Gone once the level is complete.
  Widget _examEntry(List<StudyModule> modules) => ValueListenableBuilder<Box>(
    valueListenable: Hive.box(
      'srs_meta',
    ).listenable(keys: ['modules', ExamRepository.key]),
    builder: (context, _, _) {
      if (modules.isEmpty || _repo.allPassed(modules)) {
        return const SizedBox.shrink();
      }
      final now = DateTime.now();
      final retry = ExamRepository().retryAt(widget.level, now);
      return Padding(
        padding: const EdgeInsets.only(bottom: 18),
        child: retry != null
            ? Text(
                tr.examCooldown(whenLabel(retry, now)),
                style: KText.serif(
                  size: 15,
                  color: KColors.inkSoft,
                  style: FontStyle.italic,
                ),
              )
            : GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ExamPage(
                        level: widget.level,
                        modules: modules,
                        repo: _repo,
                      ),
                    ),
                  );
                  if (mounted) setState(() {});
                },
                child: StubButton(tr.examEntry(widget.level)),
              ),
      );
    },
  );

  Widget _testToggle() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      decoration: BoxDecoration(
        border: Border.all(color: KColors.ink, width: 2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => _testMode = !_testMode),
            child: Row(
              children: [
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: _testMode ? KColors.ink : KColors.card,
                    border: Border.all(color: KColors.ink, width: 2.5),
                  ),
                  child: _testMode
                      ? Icon(Icons.check, size: 16, color: KColors.card)
                      : null,
                ),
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
            GestureDetector(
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
        child: FutureBuilder<List<StudyModule>>(
          future: _modules,
          builder: (context, snap) {
            final modules = snap.data;
            if (modules == null) {
              return Center(
                child: CircularProgressIndicator(color: KColors.ink),
              );
            }
            return ValueListenableBuilder<Box>(
              valueListenable: Hive.box('srs_cards').listenable(),
              builder: (context, box, _) {
                final srs = SrsRepository();
                return Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: ListView(
                      padding: const EdgeInsets.fromLTRB(24, 16, 24, 64),
                      children: [
                        Text(
                          tr.modulesBlurb,
                          style: KText.serif(
                            size: 17,
                            color: KColors.inkSoft,
                            style: FontStyle.italic,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 28),
                        _examEntry(modules),
                        GestureDetector(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => StudyPage(level: widget.level),
                            ),
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              vertical: 18,
                              horizontal: 20,
                            ),
                            decoration: paperDecoration(
                              color: KColors.ink,
                              shadowOffset: 4,
                              radius: 0,
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    tr
                                        .studyLevelKanji(widget.level)
                                        .toUpperCase(),
                                    style: KText.mono(
                                      size: 13,
                                      weight: FontWeight.w700,
                                      letterSpacing: 3,
                                      color: KColors.card,
                                    ),
                                  ),
                                ),
                                Icon(Icons.arrow_forward, color: KColors.card),
                              ],
                            ),
                          ),
                        ),
                        // A development tool: it opens locked quizzes and
                        // erases results, so it is not in release builds.
                        if (kDebugMode) ...[
                          const SizedBox(height: 20),
                          _testToggle(),
                        ],
                        const SizedBox(height: 32),
                        KSectionLabel(tr.modulesTitle.toUpperCase()),
                        const SizedBox(height: 24),
                        for (var i = 0; i < modules.length; i++)
                          _ModuleCard(
                            number: i + 1,
                            module: modules[i],
                            previous: i == 0 ? null : modules[i - 1],
                            testMode: _testMode,
                            unlocked: _repo.isUnlocked(modules, i),
                            progress: _repo.progress(modules[i].id),
                            seen: srs.seenAmong(modules[i].kanji),
                            passMark: _repo.passMark,
                            onQuiz: () => _openQuiz(modules, i),
                          ),
                      ],
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({
    required this.number,
    required this.testMode,
    required this.module,
    required this.previous,
    required this.unlocked,
    required this.progress,
    required this.seen,
    required this.passMark,
    required this.onQuiz,
  });

  final int number;
  final bool testMode;
  final StudyModule module;
  final StudyModule? previous;
  final bool unlocked;
  final ModuleProgress progress;
  final int seen;
  final int passMark;
  final VoidCallback onQuiz;

  @override
  Widget build(BuildContext context) {
    final total = module.kanji.length;
    final ready = testMode || (unlocked && seen >= total);
    final dim = !unlocked && !testMode;

    return Padding(
      padding: const EdgeInsets.only(bottom: 22),
      child: Opacity(
        opacity: dim ? 0.55 : 1,
        child: Container(
          decoration: paperDecoration(shadowOffset: 4, radius: 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      width: 64,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: progress.passed ? KColors.ink : KColors.card,
                        border: Border(
                          right: BorderSide(color: KColors.ink, width: 2.5),
                        ),
                      ),
                      child: progress.passed
                          ? Icon(Icons.check, color: KColors.card, size: 28)
                          : Text(
                              number.toString().padLeft(2, '0'),
                              style: KText.mono(
                                size: 20,
                                weight: FontWeight.w700,
                              ),
                            ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(18, 16, 16, 16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              module.name,
                              style: KText.serif(
                                size: 22,
                                weight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              module.kanji.join(' '),
                              style: KText.serif(size: 20, height: 1.4),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              height: 12,
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: KColors.ink,
                                  width: 2,
                                ),
                              ),
                              alignment: Alignment.centerLeft,
                              child: FractionallySizedBox(
                                widthFactor: total == 0 ? 0 : seen / total,
                                child: Container(color: KColors.ink),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              tr.kanjiLearned(seen, total).toUpperCase(),
                              style: KText.mono(
                                size: 10,
                                letterSpacing: 1.5,
                                color: KColors.inkSoft,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(height: 2.5, color: KColors.ink),
              _footer(ready),
            ],
          ),
        ),
      ),
    );
  }

  Widget _footer(bool ready) {
    if (!unlocked && !testMode) {
      return _note(tr.lockedPassFirst(previous!.name).toUpperCase());
    }
    if (!ready) {
      final left = module.kanji.length - seen;
      return _note(tr.learnMoreToUnlock(left).toUpperCase());
    }
    final label = progress.passed
        ? tr.quizPassed(progress.best).toUpperCase()
        : progress.attempts > 0
        ? tr.quizBest(progress.best, passMark).toUpperCase()
        : tr.quizTake(passMark).toUpperCase();
    return GestureDetector(
      onTap: onQuiz,
      child: Container(
        color: progress.passed ? KColors.card : KColors.ink,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: KText.mono(
                  size: 11,
                  weight: FontWeight.w700,
                  letterSpacing: 2,
                  color: progress.passed ? KColors.ink : KColors.card,
                ),
              ),
            ),
            Icon(
              Icons.arrow_forward,
              size: 20,
              color: progress.passed ? KColors.ink : KColors.card,
            ),
          ],
        ),
      ),
    );
  }

  Widget _note(String text) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
    child: Text(
      text,
      style: KText.mono(size: 11, letterSpacing: 2, color: KColors.inkSoft),
    ),
  );
}
