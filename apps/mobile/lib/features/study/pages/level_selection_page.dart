import '../../guide/guide_page.dart';
import '../../kana/kana_path.dart';
import '../../notebook/notebook_page.dart';
import '../repositories/kanji_meanings.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:hive_flutter/hive_flutter.dart';
import '../../../theme/app_theme.dart';
import '../models/kanji.dart';
import '../../../l10n/locale_controller.dart';
import '../../kana/kana_dojo_strip.dart';
import '../../settings/app_settings.dart';
import '../../settings/settings_page.dart';
import '../format.dart';
import '../repositories/kanji_repository.dart';
import '../repositories/srs_repository.dart';
import '../modules/module_repository.dart';
import '../modules/session_planner.dart';
import '../modules/study_module.dart';
import 'module_quiz_page.dart';
import 'study_page.dart';
import 'modules_page.dart';
import '../widgets/card_parts.dart';
import '../exam/exam_page.dart';
import '../exam/exam_repository.dart';
import '../widgets/ticket.dart';
import '../../../brand/kippu_mark.dart';
import '../../widget/kanji_widget.dart';
import 'kanji_detail_page.dart';
import '../../../theme/motion.dart';

class LevelSelectionPage extends StatefulWidget {
  const LevelSelectionPage({super.key});

  @override
  State<LevelSelectionPage> createState() => _LevelSelectionPageState();
}

class _LevelSelectionPageState extends State<LevelSelectionPage> {
  static const _levels = ExamRepository.levels;

  static String _levelName(String level) => switch (level) {
    'N5' => tr.levelBeginner,
    'N4' => tr.levelElementary,
    'N3' => tr.levelIntermediate,
    'N2' => tr.levelPreAdvanced,
    _ => tr.levelAdvanced,
  };

  late final Map<String, Future<List<Kanji>>> _data;
  late final ModuleRepository _modules;
  late final Future<_Catalog> _catalog;

  @override
  void initState() {
    super.initState();
    final repo = KanjiRepository();
    _data = {
      for (final level in _levels)
        level: repo.loadJLPT(level).catchError((_) => <Kanji>[]),
    };
    _modules = ModuleRepository(loadAsset: rootBundle.loadString);
    _catalog = _load();
    _data['N5']!.then(updateKanjiWidget).ignore();
  }

  Future<_Catalog> _load() async => _Catalog(
    {for (final level in _levels) level: await _data[level]!},
    await _modules.load(),
    _modules,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        child: Column(
          children: [
            const _TopBar(),
            Expanded(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 560),
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(20, 24, 22, 48),
                    children: [
                      Reveal(child: _TodayPanel(catalog: _catalog)),
                      const SizedBox(height: 26),
                      const Reveal(order: 1, child: _WeekStrip()),
                      const SizedBox(height: 32),
                      Reveal(
                        order: 2,
                        child: _KanjiOfTheDay(future: _data['N5']!),
                      ),
                      const SizedBox(height: 40),
                      Reveal(
                        order: 3,
                        child: KSectionLabel(tr.shelves.toUpperCase()),
                      ),
                      const SizedBox(height: 18),
                      for (final pair in const [
                        ['N5', 'N4'],
                        ['N3', 'N2'],
                      ]) ...[
                        IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              for (final level in pair) ...[
                                if (level != pair.first)
                                  const SizedBox(width: 18),
                                Expanded(
                                  child: Reveal(
                                    order: level == 'N5' || level == 'N4'
                                        ? 4
                                        : 5,
                                    child: _tile(level),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        const SizedBox(height: 18),
                      ],
                      Reveal(order: 6, child: _tile('N1', wide: true)),
                      const SizedBox(height: 40),
                      const Reveal(order: 7, child: KanaDojoStrip()),
                      const SizedBox(height: 32),
                      Center(
                        child: Text(
                          tr.slowAndSteady,
                          style: KText.serif(
                            size: 14,
                            color: KColors.inkFaint,
                            style: FontStyle.italic,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tile(String level, {bool wide = false}) => _LevelTile(
    level: level,
    label: _levelName(level),
    future: _data[level]!,
    catalog: _catalog,
    wide: wide,
  );
}

/// Everything a session is planned from.
class _Catalog {
  const _Catalog(this.kanji, this.modules, this.repo);
  final Map<String, List<Kanji>> kanji;
  final List<StudyModule> modules;
  final ModuleRepository repo;
}

/// Always on screen: the mark, the notebook and the settings.
class _TopBar extends StatelessWidget {
  const _TopBar();

  void _open(BuildContext context, Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: KColors.ink, width: 3)),
      ),
      child: Row(
        children: [
          const Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: KippuLogo(size: 40),
              ),
            ),
          ),
          ListenableBuilder(
            listenable: AppSettings.instance,
            builder: (context, _) => Beckon(
              on: !AppSettings.instance.guideSeen,
              child: _BarButton(
                icon: Icons.priority_high,
                label: tr.guideTitle,
                onTap: () => openGuide(context),
              ),
            ),
          ),
          const SizedBox(width: 10),
          _BarButton(
            icon: Icons.bookmark_border,
            label: tr.notebook,
            onTap: () => _open(context, const NotebookPage()),
          ),
          const SizedBox(width: 10),
          _BarButton(
            icon: Icons.settings_outlined,
            label: tr.settings,
            filled: true,
            onTap: () => _open(context, const SettingsPage()),
          ),
        ],
      ),
    );
  }
}

class _BarButton extends StatelessWidget {
  const _BarButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.filled = false,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: label,
      child: Semantics(
        button: true,
        label: label,
        child: Pressable(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: filled ? KColors.ink : KColors.card,
              border: Border.all(color: KColors.ink, width: 3),
            ),
            child: Icon(
              icon,
              size: 22,
              color: filled ? KColors.card : KColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

// ───────────────────────── today ─────────────────────────

/// What to do today: reviews that are due plus new kanji, in one session.
/// When a module quiz is what stands in the way, it leads there instead.
class _TodayPanel extends StatelessWidget {
  const _TodayPanel({required this.catalog});

  final Future<_Catalog> catalog;

  @override
  Widget build(BuildContext context) => FutureBuilder<_Catalog>(
    future: catalog,
    builder: (context, snap) => ListenableBuilder(
      listenable: Listenable.merge([
        Hive.box('srs_cards').listenable(),
        Hive.box('srs_meta').listenable(),
        AppSettings.instance,
      ]),
      builder: (context, _) => _panel(context, snap.data),
    ),
  );

  Widget _panel(BuildContext context, _Catalog? data) {
    if (KanaPath.waiting) return const KanaPathPanel();
    final srs = SrsRepository();
    final now = DateTime.now();
    final settings = AppSettings.instance;
    final plan = data == null
        ? null
        : planSession(
            kanji: data.kanji,
            modules: data.modules,
            repo: data.repo,
            srs: srs,
            newPerDay: settings.newPerDay,
            maxReviews: settings.maxReviews,
            now: now,
          );
    // If a level could not be read, the session is where that is explained.
    final broken = data != null && data.kanji.values.any((l) => l.isEmpty);
    final hasWork = plan != null && (plan.hasWork || broken);
    final quiz = plan?.quizIndex;
    final more = plan?.limitReached ?? false;
    final next = srs.nextDue(now);
    final streak = srs.streak(now);

    void study() => Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const StudyPage()),
    );
    void takeQuiz() => Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ModuleQuizPage(
          modules: data!.modules,
          index: quiz!,
          repo: data.repo,
        ),
      ),
    );

    return Pressable(
      behavior: HitTestBehavior.opaque,
      onTap: hasWork ? study : (quiz != null ? takeQuiz : null),
      child: Ticket(
        body: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Wrap(
                alignment: WrapAlignment.spaceBetween,
                spacing: 8,
                runSpacing: 8,
                children: [
                  Stamp(tr.today),
                  Stamp('$streak ${tr.daysInARow(streak)}', filled: true),
                ],
              ),
              const SizedBox(height: 16),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    plan == null
                        ? Text(
                            '…',
                            style: KText.serif(
                              size: 96,
                              weight: FontWeight.w700,
                              height: 1,
                            ),
                          )
                        : CountUp(
                            plan.reviews.length,
                            style: KText.serif(
                              size: 96,
                              weight: FontWeight.w700,
                              height: 1,
                            ),
                          ),
                    const SizedBox(width: 16),
                    Text(
                      '+ ${plan?.fresh.length ?? '…'}',
                      style: KText.serif(
                        size: 44,
                        weight: FontWeight.w700,
                        height: 1,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                tr.reviewsDueNewKanji.toUpperCase(),
                textAlign: TextAlign.center,
                style: KText.mono(
                  size: 11,
                  letterSpacing: 1.5,
                  color: KColors.inkSoft,
                ),
              ),
            ],
          ),
        ),
        stub: Stack(
          children: [
            const Positioned.fill(child: HalftoneBand()),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (hasWork) StubButton(tr.startSession),
                  if (more) ...[
                    if (hasWork) const SizedBox(height: 10),
                    Pressable(
                      behavior: HitTestBehavior.opaque,
                      onTap: () =>
                          srs.learnMore(now, newPerDay: settings.newPerDay),
                      child: StubButton(tr.learnMore(SrsRepository.extraBatch)),
                    ),
                    if (srs.heavyDay(
                      now,
                      newPerDay: settings.newPerDay,
                      maxReviews: settings.maxReviews,
                    ))
                      Padding(
                        padding: const EdgeInsets.only(top: 8),
                        child: Container(
                          color: KColors.card,
                          padding: const EdgeInsets.all(8),
                          child: Text(
                            tr.heavyDayNote,
                            textAlign: TextAlign.center,
                            style: KText.serif(
                              size: 14,
                              color: KColors.inkSoft,
                              style: FontStyle.italic,
                              height: 1.35,
                            ),
                          ),
                        ),
                      ),
                  ],
                  if (quiz != null) ...[
                    if (hasWork) const SizedBox(height: 10),
                    Pressable(
                      behavior: HitTestBehavior.opaque,
                      onTap: takeQuiz,
                      child: StubButton(
                        tr.takeQuiz(data!.modules[quiz].name),
                        filled: !hasWork,
                      ),
                    ),
                  ],
                  if (!hasWork && quiz == null && !more)
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: KColors.card,
                        border: Border.all(color: KColors.ink, width: 3),
                      ),
                      child: Text(
                        plan == null
                            ? '…'
                            : next == null
                            ? tr.allDoneToday.toUpperCase()
                            : tr
                                  .allDoneNext(whenLabel(next, now))
                                  .toUpperCase(),
                        textAlign: TextAlign.center,
                        style: KText.mono(
                          size: 12,
                          weight: FontWeight.w500,
                          letterSpacing: 2,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ───────────────────────── week ─────────────────────────

/// The last seven days as a row of stamps, and the totals under them.
class _WeekStrip extends StatelessWidget {
  const _WeekStrip();

  static List<String> get _names => [
    tr.weekMon,
    tr.weekTue,
    tr.weekWed,
    tr.weekThu,
    tr.weekFri,
    tr.weekSat,
    tr.weekSun,
  ].map((d) => d.toUpperCase()).toList();

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        Hive.box('srs_cards').listenable(),
        Hive.box('srs_meta').listenable(keys: ['study_days']),
      ]),
      builder: (context, _) {
        final srs = SrsRepository();
        final now = DateTime.now();
        final week = srs.lastDays(now);
        final st = srs.stats(now);

        return Column(
          children: [
            Row(
              children: [
                for (var i = 0; i < week.length; i++)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 3),
                      child: Column(
                        children: [
                          Container(
                            height: 30,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: week[i] ? KColors.ink : KColors.card,
                              border: Border.all(
                                color: i == week.length - 1
                                    ? KColors.ink
                                    : KColors.inkFaint,
                                width: i == week.length - 1 ? 3 : 1.5,
                              ),
                            ),
                            child: week[i]
                                ? Icon(
                                    Icons.check,
                                    size: 16,
                                    color: KColors.card,
                                  )
                                : null,
                          ),
                          const SizedBox(height: 5),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              _names[now
                                      .subtract(
                                        Duration(days: week.length - 1 - i),
                                      )
                                      .weekday -
                                  1],
                              style: KText.mono(
                                size: 9,
                                letterSpacing: 1,
                                color: KColors.inkSoft,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Wrap(
              alignment: WrapAlignment.center,
              spacing: 18,
              runSpacing: 6,
              children: [
                _total(st.seen, tr.seen),
                _total(st.known, tr.known),
                _total(st.reviews, tr.reviews),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              tr.missedDayForgiven,
              textAlign: TextAlign.center,
              style: KText.serif(
                size: 13,
                color: KColors.inkFaint,
                style: FontStyle.italic,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _total(int value, String label) => Row(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.baseline,
    textBaseline: TextBaseline.alphabetic,
    children: [
      Text('$value', style: KText.serif(size: 20, weight: FontWeight.w700)),
      const SizedBox(width: 6),
      Text(label.toUpperCase(), style: KText.label(size: 10)),
    ],
  );
}

// ───────────────────────── kanji of the day ─────────────────────────

class _KanjiOfTheDay extends StatelessWidget {
  final Future<List<Kanji>> future;
  const _KanjiOfTheDay({required this.future});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<Kanji>>(
      future: future,
      builder: (context, snap) {
        final list = snap.data;
        if (list == null || list.isEmpty) return const SizedBox.shrink();
        final k = kanjiOfDay(list, DateTime.now());

        return Pressable(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => KanjiDetailPage(kanji: k)),
          ),
          child: Ticket(
            shadow: 5,
            body: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 104,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      border: BorderDirectional(
                        end: BorderSide(color: KColors.ink, width: 3),
                      ),
                    ),
                    child: BoldGlyph(k.kanji, 62),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Stamp(tr.kanjiOfTheDay),
                          const SizedBox(height: 10),
                          Text(
                            k.localMeanings.take(2).join(', '),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: KText.serif(
                              size: 21,
                              weight: FontWeight.w700,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${k.mainReading}  ·  ${tr.strokeCount(k.strokes)}',
                            style: KText.mono(size: 12, color: KColors.inkSoft),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

// ───────────────────────── level tiles ─────────────────────────

class _LevelTile extends StatelessWidget {
  final String level;
  final String label;
  final Future<List<Kanji>> future;
  final Future<_Catalog> catalog;

  /// A low strip across the page instead of a card with its kanji.
  final bool wide;

  static const _levels = ExamRepository.levels;

  const _LevelTile({
    required this.level,
    required this.label,
    required this.future,
    required this.catalog,
    this.wide = false,
  });

  /// The face of each shelf's card.
  static const _faces = {'N5': '日', 'N4': '会', 'N3': '政', 'N2': '党'};

  /// Levels above N5 open once every N5 quiz is passed. Kanji already being
  /// learned (from a restored backup) keep their level open.
  bool _locked(_Catalog? data) {
    if (level == 'N5' || data == null || data.modules.isEmpty) return false;
    return !data.repo.allPassed(data.modules) &&
        SrsRepository().seenAmong(data.kanji[level]!.map((k) => k.kanji)) == 0;
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<_Catalog>(
    future: catalog,
    builder: (context, data) => ListenableBuilder(
      listenable: Hive.box('srs_meta').listenable(keys: ['modules']),
      builder: (context, _) => _tile(context, data.data, _locked(data.data)),
    ),
  );

  /// The exam that skips straight to this level: the one of the level below,
  /// while this one has not been started.
  String? _skipExam(_Catalog? data) {
    final i = _levels.indexOf(level);
    if (i == 0 || data == null) return null;
    final below = _levels[i - 1];
    if (ExamRepository().passed(below)) return null;
    // The N5 quizzes prove as much as its exam.
    if (below == 'N5' && data.repo.allPassed(data.modules)) return null;
    final started = SrsRepository().seenAmong(
      data.kanji[level]!.map((k) => k.kanji),
    );
    return started == 0 ? below : null;
  }

  void _open(BuildContext context) => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => ModulesPage(level: level)),
  );

  void _tap(BuildContext context, _Catalog? data, bool locked) {
    final exam = _skipExam(data);
    if (exam == null) {
      _open(context);
      return;
    }
    final now = DateTime.now();
    final retry = ExamRepository().retryAt(exam, now);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      // Paper, so the ticket's notches open onto what is around it.
      backgroundColor: KColors.paper,
      elevation: 0,
      shape: Border(top: BorderSide(color: KColors.ink, width: 4)),
      builder: (sheet) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 20, 22, 26),
          child: Ticket(
            body: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Stamp(level, filled: true),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    tr.skipTitle(level),
                    style: KText.serif(size: 24, weight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tr.skipBody(exam),
                    style: KText.serif(size: 16, height: 1.45),
                  ),
                ],
              ),
            ),
            stub: Padding(
              padding: const EdgeInsets.fromLTRB(14, 4, 14, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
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
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Navigator.pop(sheet);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ExamPage(
                              level: exam,
                              modules: data!.modules,
                              repo: data.repo,
                            ),
                          ),
                        );
                      },
                      child: StubButton(tr.skipExam(exam), filled: true),
                    ),
                  const SizedBox(height: 12),
                  if (locked)
                    Text(
                      tr.levelLockedNote(level),
                      style: KText.serif(
                        size: 14,
                        color: KColors.inkSoft,
                        style: FontStyle.italic,
                      ),
                    )
                  else
                    Pressable(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Navigator.pop(sheet);
                        _open(context);
                      },
                      child: StubButton(tr.studyLevelKanji(level)),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tile(BuildContext context, _Catalog? data, bool locked) {
    return FutureBuilder<List<Kanji>>(
      future: future,
      builder: (context, snapshot) {
        final list = snapshot.data;
        final ready = list != null && list.isNotEmpty;

        final name = FittedBox(
          fit: BoxFit.scaleDown,
          alignment: AlignmentDirectional.centerStart,
          child: Text(
            label,
            style: KText.serif(size: 18, weight: FontWeight.w700),
          ),
        );
        final progress = locked
            ? Text(tr.finishN5First.toUpperCase(), style: KText.label(size: 10))
            : ready
            ? _Progress(list: list)
            : Text(
                list == null ? '' : tr.comingSoon.toUpperCase(),
                style: KText.label(size: 10),
              );
        final mark = Icon(
          (list == null || ready) && !locked
              ? Icons.arrow_forward
              : Icons.lock_outline,
          size: 18,
          color: KColors.ink,
        );

        return Semantics(
          button: true,
          child: Opacity(
            opacity: list == null || ready ? 1 : 0.5,
            child: Pressable(
              behavior: HitTestBehavior.opaque,
              onTap: locked || ready
                  ? () async {
                      // Kanji before hiragana is a choice, not an accident.
                      if (level == 'N5' &&
                          KanaPath.waiting &&
                          !await KanaPath.confirmKanji(context)) {
                        return;
                      }
                      if (context.mounted) _tap(context, data, locked);
                    }
                  : null,
              child: Ticket(
                shadow: 5,
                body: wide
                    ? Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Stamp(level),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  name,
                                  const SizedBox(height: 6),
                                  progress,
                                ],
                              ),
                            ),
                            const SizedBox(width: 12),
                            mark,
                          ],
                        ),
                      )
                    : Padding(
                        padding: const EdgeInsets.fromLTRB(10, 10, 10, 2),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Stamp(level, filled: level == 'N5'),
                                mark,
                              ],
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: Center(
                                child: BoldGlyph(_faces[level]!, 58),
                              ),
                            ),
                          ],
                        ),
                      ),
                stub: wide
                    ? null
                    : Padding(
                        padding: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [name, const SizedBox(height: 6), progress],
                        ),
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _Progress extends StatelessWidget {
  final List<Kanji> list;
  const _Progress({required this.list});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Box>(
      valueListenable: Hive.box('srs_cards').listenable(),
      builder: (context, box, _) {
        final seen = list.where((k) => box.containsKey(k.kanji)).length;
        final fraction = list.isEmpty ? 0.0 : seen / list.length;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 10,
              decoration: BoxDecoration(
                border: Border.all(color: KColors.ink, width: 2),
              ),
              alignment: Alignment.centerLeft,
              child: FractionallySizedBox(
                widthFactor: fraction.clamp(0.0, 1.0),
                child: Container(color: KColors.ink),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '\u200E$seen / ${list.length}\u200E',
              style: KText.mono(
                size: 11,
                letterSpacing: 1.5,
                color: KColors.inkSoft,
              ),
            ),
          ],
        );
      },
    );
  }
}
