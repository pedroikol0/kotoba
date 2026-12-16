import '../guide/guide_page.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kippu_kana/kippu_kana.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../study/speech.dart';
import '../study/widgets/card_parts.dart';
import '../study/widgets/ticket.dart';
import '../settings/app_settings.dart';
import 'kana_exam.dart';
import 'kana_game_page.dart';
import 'kana_read_page.dart';
import 'kana_help.dart';
import 'kana_learn_page.dart';
import 'kana_progress.dart';
import 'kana_widgets.dart';
import '../../theme/motion.dart';

/// The kana dojo: the tables to learn from, and the way into the time attack.
class KanaPage extends StatefulWidget {
  const KanaPage({super.key});

  @override
  State<KanaPage> createState() => _KanaPageState();
}

class _KanaPageState extends State<KanaPage> {
  var _script = KanaScript.hiragana;
  var _marked = false;

  // The kana stay hidden until asked for.
  var _table = false;

  void _open(Widget page) =>
      Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(
          tr.kanaDojo.toUpperCase(),
          style: KText.label(color: KColors.ink, size: 13),
        ),
        leading: KIconButton(
          icon: Icons.arrow_back,
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: const [GuideButton(topic: 'kanamethod', hint: true)],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ValueListenableBuilder<Box>(
              valueListenable: Hive.box(
                'srs_meta',
              ).listenable(keys: [KanaProgress.masteryKey]),
              builder: (context, box, _) => ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 22, 48),
                children: [
                  const KanaHelp(),
                  const SizedBox(height: 20),
                  _mode(
                    title: tr.timeAttack,
                    blurb: tr.timeAttackBlurb,
                    glyph: '速',
                    filled: true,
                    open: const KanaGamePage(),
                  ),
                  const SizedBox(height: 24),
                  _mode(
                    title: tr.kanaLearn,
                    blurb: tr.kanaLearnBlurb,
                    glyph: '学',
                    open: const KanaLearnPage(),
                  ),
                  const SizedBox(height: 24),
                  _mode(
                    title: tr.kanaReadTitle,
                    blurb: tr.kanaReadBlurb,
                    glyph: '読',
                    open: const KanaReadPage(),
                  ),
                  const SizedBox(height: 24),
                  ListenableBuilder(
                    listenable: AppSettings.instance,
                    builder: (context, _) => _mode(
                      title: AppSettings.instance.kanaExamPassed
                          ? '${tr.kanaExamTitle} · ${tr.kanaExamPassedBadge}'
                          : tr.kanaExamTitle,
                      blurb: tr.kanaExamBlurb,
                      glyph: '試',
                      open: const KanaExamPage(),
                    ),
                  ),
                  const SizedBox(height: 32),
                  KanaButton(
                    (_table ? tr.kanaHideTable : tr.kanaShowTable)
                        .toUpperCase(),
                    onTap: () => setState(() => _table = !_table),
                  ),
                  if (_table) ..._tableSection(KanaProgress(box)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _tableSection(KanaProgress progress) => [
    const SizedBox(height: 14),
    KanaScriptTabs(
      value: _script,
      onChanged: (s) => setState(() => _script = s),
    ),
    const SizedBox(height: 14),
    Text(
      tr.kanaChartHint,
      textAlign: TextAlign.center,
      style: KText.serif(
        size: 14,
        color: KColors.inkSoft,
        style: FontStyle.italic,
      ),
    ),
    const SizedBox(height: 14),
    // The table reads left to right in every language.
    Directionality(
      textDirection: TextDirection.ltr,
      child: Column(
        children: [
          for (final row in kanaRows(_script, marked: _marked))
            _row(row, progress),
        ],
      ),
    ),
    const SizedBox(height: 14),
    KanaButton(
      tr.kanaDakuten.toUpperCase(),
      filled: _marked,
      onTap: () => setState(() => _marked = !_marked),
    ),
  ];

  /// One of the two ways in, as a ticket like the shelves on the home page.
  Widget _mode({
    required String title,
    required String blurb,
    required String glyph,
    required Widget open,
    bool filled = false,
  }) => Semantics(
    button: true,
    child: Pressable(
      behavior: HitTestBehavior.opaque,
      onTap: () => _open(open),
      child: Ticket(
        body: Padding(
          padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
          child: Row(
            children: [
              BoldGlyph(glyph, 56),
              const SizedBox(width: 18),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: KText.serif(
                        size: 24,
                        weight: FontWeight.w700,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(blurb, style: KText.serif(size: 14, height: 1.35)),
                  ],
                ),
              ),
            ],
          ),
        ),
        stub: Padding(
          padding: const EdgeInsets.fromLTRB(14, 4, 14, 14),
          child: StubButton(tr.kanaStart, filled: filled),
        ),
      ),
    ),
  );

  Widget _row(KanaRow row, KanaProgress progress) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Row(
      children: [
        for (final g in row.cells) ...[
          Expanded(child: g == null ? const SizedBox() : _tile(g, progress)),
          const SizedBox(width: 6),
        ],
        SizedBox(
          width: 34,
          child: IconButton(
            padding: EdgeInsets.zero,
            tooltip: tr.kanaPracticeRow,
            icon: Icon(Icons.play_arrow, color: KColors.ink),
            onPressed: () => _open(KanaGamePage(drill: row)),
          ),
        ),
      ],
    ),
  );

  /// Three dots fill up as the kana is answered right in a row.
  Widget _tile(Gana g, KanaProgress progress) {
    final streak = progress.streak(g.char);
    final known = streak >= KanaProgress.mastered;
    final fg = known ? KColors.card : KColors.ink;
    return Semantics(
      button: true,
      label: '${g.char} ${g.romaji}',
      excludeSemantics: true,
      child: Pressable(
        onTap: () => Speech.instance.speak(g.char),
        child: Container(
          height: 62,
          decoration: framed(filled: known, width: 2, shadow: 2),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              children: [
                Text(g.char, style: KText.serif(size: 24, color: fg)),
                Text(g.romaji, style: KText.mono(size: 9, color: fg)),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    for (var i = 0; i < KanaProgress.mastered; i++)
                      Container(
                        width: 4,
                        height: 4,
                        margin: const EdgeInsets.all(1),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: i < streak ? fg : Colors.transparent,
                          border: Border.all(color: fg, width: 0.8),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
