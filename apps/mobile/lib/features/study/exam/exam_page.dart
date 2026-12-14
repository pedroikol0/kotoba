import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import '../../../l10n/locale_controller.dart';
import '../../../theme/app_theme.dart';
import '../../celebrate/celebration_page.dart';
import '../../celebrate/moment.dart';
import '../../share/certificate_page.dart';
import '../format.dart';
import '../modules/module_repository.dart';
import '../modules/study_module.dart';
import '../repositories/kanji_repository.dart';
import '../repositories/srs_repository.dart';
import '../widgets/card_parts.dart';
import '../widgets/ticket.dart';
import 'exam.dart';
import 'exam_repository.dart';
import '../../../theme/motion.dart';

/// The exam of a whole level: passing it skips the level and those below.
/// [modules] are the N5 ones, which passing any exam completes.
class ExamPage extends StatefulWidget {
  const ExamPage({
    super.key,
    required this.level,
    required this.modules,
    required this.repo,
    this.random,
  });

  final String level;
  final List<StudyModule> modules;
  final ModuleRepository repo;

  /// Fixes which questions are drawn, for tests.
  final Random? random;

  @override
  State<ExamPage> createState() => _ExamPageState();
}

class _ExamPageState extends State<ExamPage> {
  late final Future<ExamBank> _bank = rootBundle
      .loadString('assets/exams/${widget.level.toLowerCase()}.json')
      .then(ExamBank.parse);

  List<ExamQuestion>? _questions;
  List<int?> _chosen = const [];
  int _current = 0;
  ExamResult? _result;

  bool get _running => _questions != null && _result == null;

  void _start(ExamBank bank) => setState(() {
    _questions = buildExam(bank, widget.random ?? Random());
    _chosen = List.filled(_questions!.length, null);
    _current = 0;
  });

  Future<void> _next() async {
    if (_current < _questions!.length - 1) {
      setState(() => _current++);
      return;
    }
    final result = ExamResult(_questions!, _chosen);
    setState(() => _result = result);
    final levels = ExamRepository.levels;
    final kanji = [
      for (final l in levels.take(levels.indexOf(widget.level) + 1))
        ...await KanjiRepository().loadJLPT(l),
    ];
    await ExamRepository().finish(
      level: widget.level,
      result: result,
      modules: widget.modules,
      moduleRepo: widget.repo,
      srs: SrsRepository(),
      kanji: kanji.map((k) => k.kanji),
      now: DateTime.now(),
    );
    if (!mounted) return;
    setState(() {});
    if (result.passed) await celebrate(context, Moment.exam(widget.level));
  }

  Future<void> _leave() async {
    final leave = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: KColors.card,
        shape: Border.all(color: KColors.ink, width: 4),
        elevation: 0,
        title: Text(
          tr.examLeaveTitle,
          style: KText.serif(size: 22, weight: FontWeight.w700),
        ),
        content: Text(
          tr.examLeaveBody,
          style: KText.serif(size: 16, color: KColors.inkSoft),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(
              tr.cancel.toUpperCase(),
              style: KText.mono(weight: FontWeight.w700),
            ),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              tr.examLeave.toUpperCase(),
              style: KText.mono(weight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
    if (leave == true && mounted) {
      // Nothing left to lose: let the page close.
      setState(() => _questions = null);
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) Navigator.of(context).pop();
      });
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !_running,
    onPopInvokedWithResult: (didPop, _) {
      if (!didPop) _leave();
    },
    child: Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(
          tr.examTitle(widget.level).toUpperCase(),
          style: KText.label(color: KColors.ink, size: 13),
        ),
        leading: KIconButton(
          icon: Icons.arrow_back,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: _result != null
                ? _buildResult(_result!)
                : _questions != null
                ? _buildQuestion()
                : _buildIntro(),
          ),
        ),
      ),
    ),
  );

  Widget _buildIntro() => FutureBuilder<ExamBank>(
    future: _bank,
    builder: (context, snap) {
      final bank = snap.data;
      return ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 22, 48),
        children: [
          Ticket(
            body: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    alignment: WrapAlignment.spaceBetween,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      Stamp(widget.level, filled: true),
                      Stamp('JLPT'),
                    ],
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Center(child: BoldGlyph('試', 72)),
                  ),
                  Text(
                    tr.examIntro,
                    style: KText.serif(size: 17, height: 1.45),
                  ),
                ],
              ),
            ),
            stub: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final s in ExamSection.values)
                    _line(_sectionName(s), '${s.size}'),
                  const SizedBox(height: 18),
                  if (bank != null)
                    Pressable(
                      onTap: () => _start(bank),
                      child: StubButton(tr.examStart, filled: true),
                    )
                  else
                    Center(
                      child: CircularProgressIndicator(color: KColors.ink),
                    ),
                ],
              ),
            ),
          ),
        ],
      );
    },
  );

  Widget _buildQuestion() {
    final q = _questions![_current];
    final chosen = _chosen[_current];
    final last = _current == _questions!.length - 1;
    return ListView(
      // A new question starts at the top.
      key: ValueKey(_current),
      padding: const EdgeInsets.fromLTRB(20, 8, 22, 48),
      children: [
        Row(
          children: [
            Expanded(
              child: Container(
                height: 14,
                alignment: AlignmentDirectional.centerStart,
                decoration: framed(width: 2.5, shadow: 3),
                child: FractionallySizedBox(
                  widthFactor: _current / _questions!.length,
                  heightFactor: 1,
                  child: ColoredBox(color: KColors.ink),
                ),
              ),
            ),
            const SizedBox(width: 16),
            Stamp('\u200E${_current + 1} / ${_questions!.length}\u200E'),
          ],
        ),
        const SizedBox(height: 20),
        Ticket(
          body: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: Stamp(_sectionName(q.section), filled: true),
                ),
                const SizedBox(height: 10),
                Text(
                  _instruction(q.section),
                  style: KText.serif(
                    size: 15,
                    color: KColors.inkSoft,
                    style: FontStyle.italic,
                  ),
                ),
              ],
            ),
          ),
          stub: Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (q.passage.isNotEmpty) ...[
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: framed(width: 2, shadow: 0),
                    child: _japanese(q.passage, size: 19),
                  ),
                  const SizedBox(height: 16),
                ],
                _japanese(q.sentence, size: 22),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        for (var i = 0; i < q.options.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Semantics(
              button: true,
              selected: chosen == i,
              child: Pressable(
                key: ValueKey('option-$i'),
                behavior: HitTestBehavior.opaque,
                onTap: () => setState(() => _chosen[_current] = i),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: framed(filled: chosen == i),
                  child: _japanese(
                    q.options[i],
                    size: 20,
                    color: chosen == i ? KColors.card : KColors.ink,
                  ),
                ),
              ),
            ),
          ),
        const SizedBox(height: 8),
        // Choosing and moving on are two taps, so a slip can be fixed.
        Opacity(
          opacity: chosen == null ? 0.35 : 1,
          child: Pressable(
            onTap: chosen == null ? null : _next,
            child: StubButton(last ? tr.examFinish : tr.examNext, filled: true),
          ),
        ),
      ],
    );
  }

  /// Japanese sentence; the word asked about is underlined.
  Widget _japanese(String text, {required double size, Color? color}) {
    final style = KText.serif(size: size, height: 1.6, color: color);
    final spans = <InlineSpan>[];
    var rest = text;
    final open = rest.indexOf('【'), close = rest.indexOf('】');
    if (open >= 0 && close > open) {
      spans.add(TextSpan(text: rest.substring(0, open)));
      spans.add(
        TextSpan(
          text: rest.substring(open + 1, close),
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            decoration: TextDecoration.underline,
            decorationThickness: 2,
          ),
        ),
      );
      rest = rest.substring(close + 1);
    }
    spans.add(TextSpan(text: rest));
    return Text.rich(
      TextSpan(children: spans),
      style: style,
      // Japanese reads left to right whatever the interface language.
      textDirection: TextDirection.ltr,
      locale: const Locale('ja'),
    );
  }

  Widget _buildResult(ExamResult r) {
    final missed = r.missed;
    // Modules only cover N5; above it the kanji themselves are listed.
    final weak = [
      if (widget.level == 'N5')
        for (final m in widget.modules)
          if (m.kanji.any(missed.contains)) m,
    ];
    final retry = ExamRepository().retryAt(widget.level, DateTime.now());
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 22, 48),
      children: [
        Ticket(
          body: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Stamp(widget.level, filled: true),
                    Stamp('\u200E${r.score} / ${r.total}\u200E'),
                  ],
                ),
                const Padding(padding: EdgeInsets.only(top: 14)),
                Center(
                  child: Pop(
                    from: 0.3,
                    child: BoldGlyph(r.passed ? '合' : '否', 96),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  r.passed ? tr.examPassed : tr.examFailed,
                  textAlign: TextAlign.center,
                  style: KText.serif(size: 26, weight: FontWeight.w700),
                ),
              ],
            ),
          ),
          stub: Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final s in ExamSection.values)
                  _line(
                    _sectionName(s),
                    '\u200E${r.scoreIn(s)} / ${r.totalIn(s)}\u200E',
                  ),
                const SizedBox(height: 16),
                if (r.passed)
                  Text(
                    tr.examPassedBody(widget.level),
                    style: KText.serif(size: 16, height: 1.45),
                  )
                else ...[
                  if (weak.isNotEmpty) ...[
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Stamp(tr.examWeak),
                    ),
                    const SizedBox(height: 8),
                    for (final m in weak)
                      _line(m.name, m.kanji.where(missed.contains).join(' ')),
                    const SizedBox(height: 14),
                  ],
                  if (weak.isEmpty && missed.isNotEmpty) ...[
                    _line(tr.examWeakKanji, missed.join(' ')),
                    const SizedBox(height: 14),
                  ],
                  if (retry != null)
                    Text(
                      tr.examRetry(whenLabel(retry, DateTime.now())),
                      style: KText.serif(
                        size: 15,
                        color: KColors.inkSoft,
                        style: FontStyle.italic,
                      ),
                    ),
                ],
                const SizedBox(height: 18),
                if (r.passed) ...[
                  Pressable(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CertificatePage(
                          level: widget.level,
                          score: r.score,
                          total: r.total,
                          date: DateTime.now(),
                        ),
                      ),
                    ),
                    child: StubButton(tr.shareAchievement),
                  ),
                  const SizedBox(height: 12),
                ],
                Pressable(
                  onTap: () => Navigator.of(context).pop(),
                  child: StubButton(tr.backToShelves, filled: true),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _line(String label, String value) => Container(
    padding: const EdgeInsets.symmetric(vertical: 10),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: KColors.ink, width: 1)),
    ),
    child: Row(
      children: [
        Expanded(flex: 3, child: Text(label, style: KText.serif(size: 17))),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: KText.mono(size: 13, weight: FontWeight.w700),
          ),
        ),
      ],
    ),
  );

  static String _sectionName(ExamSection s) => switch (s) {
    ExamSection.reading => tr.examSecReading,
    ExamSection.writing => tr.examSecWriting,
    ExamSection.context => tr.examSecContext,
    ExamSection.passage => tr.examSecPassage,
  };

  static String _instruction(ExamSection s) => switch (s) {
    ExamSection.reading => tr.examAskReading,
    ExamSection.writing => tr.examAskWriting,
    ExamSection.context => tr.examAskContext,
    ExamSection.passage => tr.examAskPassage,
  };
}
