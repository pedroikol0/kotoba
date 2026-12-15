import 'package:flutter/material.dart';
import 'package:kippu_kana/kippu_kana.dart';

import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../../theme/motion.dart';
import '../settings/app_settings.dart';
import '../study/repositories/srs_repository.dart';
import '../study/widgets/card_parts.dart';
import '../study/widgets/ticket.dart';
import 'kana_learn_page.dart';
import 'kana_progress.dart';

/// The way in for someone who cannot read kana yet: hiragana first, then the
/// kanji. It can be left at any time.
class KanaPath {
  static List<Gana> get _all => allKana(const [KanaScript.hiragana]);

  static int get total => _all.length;

  /// Hiragana answered right the last time it was asked.
  static int get learned {
    final progress = KanaProgress();
    return _all.where((g) => progress.streak(g.char) > 0).length;
  }

  /// Whether kanji are still waiting for the hiragana. Never once a kanji has
  /// been studied.
  static bool get waiting {
    final settings = AppSettings.instance;
    return settings.kanaLevel == 'new' &&
        !settings.kanaPathSkipped &&
        SrsRepository().cardsBox.isEmpty &&
        learned < total;
  }

  /// Asks whether to go to the kanji all the same. True to go on.
  static Future<bool> confirmKanji(BuildContext context) async {
    final go = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: KColors.card,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: KColors.ink, width: 3),
      ),
      constraints: const BoxConstraints(maxWidth: 560),
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 22, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                tr.pathAsk,
                style: KText.serif(
                  size: 22,
                  weight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 10),
              Text(tr.pathAskBody, style: KText.serif(size: 15, height: 1.45)),
              const SizedBox(height: 22),
              Pressable(
                onTap: () => Navigator.pop(context, false),
                child: StubButton(tr.pathContinue, filled: true),
              ),
              const SizedBox(height: 12),
              Pressable(
                onTap: () => Navigator.pop(context, true),
                child: StubButton(tr.pathSkip),
              ),
            ],
          ),
        ),
      ),
    );
    if (go == true) {
      await AppSettings.instance.setKanaPathSkipped();
      return true;
    }
    if (go == false && context.mounted) openLessons(context);
    return false;
  }

  static void openLessons(BuildContext context) => Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const KanaLearnPage()),
  );
}

/// Takes the place of "today" on the home page while the hiragana comes first.
class KanaPathPanel extends StatelessWidget {
  const KanaPathPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final learned = KanaPath.learned;
    final total = KanaPath.total;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          button: true,
          child: Pressable(
            behavior: HitTestBehavior.opaque,
            onTap: () => KanaPath.openLessons(context),
            child: Ticket(
              body: Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: Stamp(tr.pathStamp),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        const BoldGlyph('あ', 72),
                        const SizedBox(width: 18),
                        Expanded(
                          child: Text(
                            tr.pathTitle,
                            style: KText.serif(
                              size: 24,
                              weight: FontWeight.w700,
                              height: 1.15,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: learned / total),
                      duration: stillness(context)
                          ? Duration.zero
                          : const Duration(milliseconds: 700),
                      curve: Curves.easeOutCubic,
                      builder: (context, value, _) => Container(
                        height: 14,
                        decoration: BoxDecoration(
                          border: Border.all(color: KColors.ink, width: 2),
                        ),
                        alignment: AlignmentDirectional.centerStart,
                        child: FractionallySizedBox(
                          widthFactor: value,
                          heightFactor: 1,
                          child: ColoredBox(color: KColors.ink),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      tr.pathProgress(learned, total),
                      style: KText.mono(size: 11, color: KColors.inkSoft),
                    ),
                  ],
                ),
              ),
              stub: Padding(
                padding: const EdgeInsets.fromLTRB(14, 6, 14, 14),
                child: StubButton(tr.pathContinue, filled: true),
              ),
            ),
          ),
        ),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(
            onPressed: AppSettings.instance.setKanaPathSkipped,
            child: Text(
              tr.pathSkip,
              style: KText.serif(
                size: 14,
                color: KColors.inkSoft,
                style: FontStyle.italic,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
