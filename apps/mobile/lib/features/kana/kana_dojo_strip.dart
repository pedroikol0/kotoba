import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kippu_kana/kippu_kana.dart';
import '../../l10n/locale_controller.dart';
import '../study/widgets/card_parts.dart';
import '../study/widgets/ticket.dart';
import 'kana_page.dart';
import 'kana_progress.dart';
import '../../theme/motion.dart';

/// The way into the kana dojo from the home page: a ticket like the others,
/// stamped optional.
class KanaDojoStrip extends StatelessWidget {
  const KanaDojoStrip({super.key});

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: Pressable(
        behavior: HitTestBehavior.opaque,
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const KanaPage()),
        ),
        child: Ticket(
          body: Padding(
            padding: const EdgeInsets.fromLTRB(14, 14, 14, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Wrap(
                  alignment: WrapAlignment.spaceBetween,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Stamp(tr.kanaDojo),
                    Stamp(tr.kanaOptional, filled: true),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Row(
                      children: [
                        BoldGlyph('あ', 56),
                        SizedBox(width: 28),
                        BoldGlyph('ア', 56),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          stub: Padding(
            padding: const EdgeInsets.fromLTRB(14, 2, 14, 14),
            child: ValueListenableBuilder<Box>(
              valueListenable: Hive.box(
                'srs_meta',
              ).listenable(keys: [KanaProgress.masteryKey]),
              builder: (context, box, _) {
                final all = allKana(KanaScript.values);
                final known = KanaProgress(box).knownAmong(all);
                return StubButton(tr.kanaMastered(known, all.length));
              },
            ),
          ),
        ),
      ),
    );
  }
}
