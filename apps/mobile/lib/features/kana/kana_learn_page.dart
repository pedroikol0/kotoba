import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kotoba_kana/kotoba_kana.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import 'kana_game_page.dart';
import 'kana_progress.dart';
import 'kana_widgets.dart';

/// Lessons, one line of the table at a time. A lesson is listed by its sounds
/// only: the kana stay out of sight until it is opened.
class KanaLearnPage extends StatefulWidget {
  const KanaLearnPage({super.key});

  @override
  State<KanaLearnPage> createState() => _KanaLearnPageState();
}

class _KanaLearnPageState extends State<KanaLearnPage> {
  var _script = KanaScript.hiragana;

  @override
  Widget build(BuildContext context) {
    final rows = kanaRows(_script, marked: true);
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(
          tr.kanaLearn.toUpperCase(),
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
              builder: (context, box, _) {
                final progress = KanaProgress(box);
                return ListView(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 48),
                  children: [
                    KanaScriptTabs(
                      value: _script,
                      onChanged: (s) => setState(() => _script = s),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      tr.kanaLearnHint,
                      textAlign: TextAlign.center,
                      style: KText.serif(
                        size: 14,
                        color: KColors.inkSoft,
                        style: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 18),
                    for (var i = 0; i < rows.length; i++)
                      _lesson(rows, i, progress),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _lesson(List<KanaRow> rows, int i, KanaProgress progress) {
    final kana = rows[i].gana;
    final known = progress.knownAmong(kana);
    final done = known == kana.length;
    final sounds = kana.map((g) => g.romaji).join('  ');
    final fg = done ? KColors.card : KColors.ink;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Semantics(
        button: true,
        label: '$sounds, $known/${kana.length}',
        excludeSemantics: true,
        child: GestureDetector(
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  KanaGamePage(drill: rows[i], next: rows.sublist(i + 1)),
            ),
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: done ? KColors.ink : KColors.card,
              border: Border.all(color: KColors.ink, width: 2),
            ),
            // Sounds read left to right in every language.
            child: Row(
              textDirection: TextDirection.ltr,
              children: [
                SizedBox(
                  width: 34,
                  child: Text(
                    '${i + 1}',
                    textDirection: TextDirection.ltr,
                    style: KText.mono(size: 12, color: fg),
                  ),
                ),
                Expanded(
                  child: Text(
                    sounds,
                    textDirection: TextDirection.ltr,
                    style: KText.mono(
                      size: 15,
                      weight: FontWeight.w700,
                      color: fg,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '$known/${kana.length}',
                  textDirection: TextDirection.ltr,
                  style: KText.mono(size: 11, color: fg),
                ),
                const SizedBox(width: 10),
                Icon(Icons.play_arrow, color: fg, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
