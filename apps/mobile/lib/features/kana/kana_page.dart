import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kotoba_kana/kotoba_kana.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../study/speech.dart';
import 'kana_game_page.dart';
import 'kana_learn_page.dart';
import 'kana_progress.dart';
import 'kana_widgets.dart';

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
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 48),
                children: [
                  _timeAttack(),
                  const SizedBox(height: 14),
                  _learn(),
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

  Widget _learn() => Semantics(
    button: true,
    child: GestureDetector(
      onTap: () => _open(const KanaLearnPage()),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: KColors.card,
          border: Border.all(color: KColors.ink, width: 3),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr.kanaLearn,
                    style: KText.serif(
                      size: 24,
                      weight: FontWeight.w700,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    tr.kanaLearnBlurb,
                    style: KText.serif(size: 14, height: 1.35),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Icon(Icons.school_outlined, color: KColors.ink, size: 32),
          ],
        ),
      ),
    ),
  );

  Widget _timeAttack() => Semantics(
    button: true,
    child: GestureDetector(
      onTap: () => _open(const KanaGamePage()),
      child: Container(
        padding: const EdgeInsets.all(20),
        color: KColors.ink,
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    tr.timeAttack,
                    style: KText.serif(
                      size: 28,
                      weight: FontWeight.w700,
                      color: KColors.card,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    tr.timeAttackBlurb,
                    style: KText.serif(
                      size: 14,
                      color: KColors.card,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Icon(Icons.timer_outlined, color: KColors.card, size: 36),
          ],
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
      child: GestureDetector(
        onTap: () => Speech.instance.speak(g.char),
        child: Container(
          height: 62,
          decoration: BoxDecoration(
            color: known ? KColors.ink : KColors.card,
            border: Border.all(color: KColors.ink, width: 1.5),
          ),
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
