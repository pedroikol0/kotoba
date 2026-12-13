import 'package:flutter/material.dart';
import 'package:kotoba_kana/kotoba_kana.dart';
import '../../l10n/locale_controller.dart';
import '../../theme/app_theme.dart';

/// A square-cornered ink button, filled when [filled].
class KanaButton extends StatelessWidget {
  final String label;
  final bool filled;
  final VoidCallback? onTap;
  final double size;

  const KanaButton(
    this.label, {
    super.key,
    this.onTap,
    this.filled = false,
    this.size = 12,
  });

  @override
  Widget build(BuildContext context) {
    final off = onTap == null;
    return Semantics(
      button: true,
      selected: filled,
      enabled: !off,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            color: filled ? KColors.ink : KColors.card,
            border: Border.all(
              color: off ? KColors.inkFaint : KColors.ink,
              width: 2.5,
            ),
          ),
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

/// A round seal with one kana in it: the mark of the kana dojo, set apart from
/// the square cards of the kanji side of the app.
class KanaSeal extends StatelessWidget {
  final String char;
  final bool filled;
  final double size;

  const KanaSeal(this.char, {super.key, this.filled = false, this.size = 64});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: filled ? KColors.ink : KColors.paper,
        border: Border.all(color: KColors.ink, width: 2.5),
      ),
      child: Text(
        char,
        textScaler: TextScaler.noScaling,
        style: KText.serif(
          size: size * 0.52,
          weight: FontWeight.w700,
          color: filled ? KColors.paper : KColors.ink,
          height: 1.1,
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
