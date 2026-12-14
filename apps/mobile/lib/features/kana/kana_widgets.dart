import 'package:flutter/material.dart';
import 'package:kippu_kana/kippu_kana.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';
import '../study/widgets/ticket.dart';
import '../../theme/motion.dart';

/// A square-cornered ink button, filled when [filled].
class KanaButton extends StatelessWidget {
  final String label;
  final bool filled;
  final VoidCallback? onTap;
  final double size;
  final bool haptic;

  const KanaButton(
    this.label, {
    super.key,
    this.onTap,
    this.filled = false,
    this.size = 12,
    this.haptic = true,
  });

  @override
  Widget build(BuildContext context) {
    final off = onTap == null;
    return Semantics(
      button: true,
      selected: filled,
      enabled: !off,
      child: Pressable(
        haptic: haptic,
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: off
              ? BoxDecoration(
                  color: KColors.card,
                  border: Border.all(color: KColors.inkFaint, width: 3),
                )
              : framed(filled: filled),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: KText.mono(
              size: size,
              weight: FontWeight.w700,
              letterSpacing: 2,
              color: filled
                  ? KColors.card
                  : off
                  ? KColors.inkFaint
                  : KColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

String scriptName(KanaScript s) =>
    s == KanaScript.hiragana ? tr.hiragana : tr.katakana;

/// Hiragana or katakana.
class KanaScriptTabs extends StatelessWidget {
  final KanaScript value;
  final ValueChanged<KanaScript> onChanged;

  const KanaScriptTabs({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final s in KanaScript.values) ...[
            Expanded(
              child: KanaButton(
                scriptName(s).toUpperCase(),
                filled: value == s,
                onTap: () => onChanged(s),
              ),
            ),
            if (s == KanaScript.hiragana) const SizedBox(width: 10),
          ],
        ],
      ),
    );
  }
}
