import '../../settings/app_settings.dart';
import 'package:flutter/material.dart';
import '../../../l10n/locale_controller.dart';
import 'package:kippu_kana/kippu_kana.dart';
import '../../../theme/app_theme.dart';

OverlayEntry? _openTip;

/// Closes the tip that is open, if any.
void closeTip() {
  _openTip?.remove();
  _openTip = null;
}

/// Shows [content] in a small black box next to the widget of [anchor]:
/// to its right when there is room, otherwise below or above it.
/// Tapping anywhere else closes it.
void showTip(BuildContext anchor, Widget content) {
  closeTip();
  final box = anchor.findRenderObject() as RenderBox?;
  final overlay = Overlay.maybeOf(anchor, rootOverlay: true);
  if (box == null || !box.attached || overlay == null) return;
  final rect = box.localToGlobal(Offset.zero) & box.size;

  late final OverlayEntry entry;
  entry = OverlayEntry(
    builder: (_) => Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: closeTip,
            child: const SizedBox.expand(),
          ),
        ),
        Positioned.fill(
          child: CustomSingleChildLayout(
            delegate: _TipLayout(rect),
            child: _TipBox(child: content),
          ),
        ),
      ],
    ),
  );
  _openTip = entry;
  overlay.insert(entry);
}

class _TipLayout extends SingleChildLayoutDelegate {
  final Rect anchor;
  _TipLayout(this.anchor);

  static const _margin = 12.0;
  static const _gap = 8.0;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      BoxConstraints(
        maxWidth: (constraints.maxWidth - _margin * 2).clamp(0, 260),
      );

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    double clampX(double x) =>
        x.clamp(_margin, size.width - childSize.width - _margin);
    double clampY(double y) =>
        y.clamp(_margin, size.height - childSize.height - _margin);

    // Beside the target when it fits.
    final rightX = anchor.right + _gap;
    if (rightX + childSize.width <= size.width - _margin) {
      return Offset(rightX, clampY(anchor.center.dy - childSize.height / 2));
    }
    // Otherwise below it, or above when the bottom is tight.
    final below = anchor.bottom + _gap;
    if (below + childSize.height <= size.height - _margin) {
      return Offset(clampX(anchor.left), below);
    }
    return Offset(
      clampX(anchor.left),
      clampY(anchor.top - _gap - childSize.height),
    );
  }

  @override
  bool shouldRelayout(_TipLayout old) => old.anchor != anchor;
}

class _TipBox extends StatelessWidget {
  final Widget child;
  const _TipBox({required this.child});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
        decoration: BoxDecoration(
          color: KColors.ink,
          border: Border.all(color: KColors.card, width: 2),
          boxShadow: [
            BoxShadow(
              color: KColors.inkSoft,
              offset: const Offset(4, 4),
              blurRadius: 0,
            ),
          ],
        ),
        child: DefaultTextStyle(
          style: KText.serif(size: 15, color: KColors.card),
          child: child,
        ),
      ),
    );
  }
}

/// Small spaced caption inside a tip.
Widget tipLabel(String text) => Text(
  text,
  style: KText.mono(size: 10, letterSpacing: 2, color: KColors.inkFaint),
);

/// Romaji for [reading], shown in a tip.
class RomajiTip extends StatelessWidget {
  final String reading;
  final String? meaning;
  const RomajiTip(this.reading, {super.key, this.meaning});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        tipLabel(tr.romaji.toUpperCase()),
        const SizedBox(height: 6),
        Text(
          toRomaji(reading),
          style: KText.mono(
            size: 22,
            weight: FontWeight.w700,
            color: KColors.card,
          ),
        ),
        if (meaning != null && meaning!.isNotEmpty) ...[
          const SizedBox(height: 8),
          Text(
            meaning!,
            style: KText.serif(
              size: 15,
              color: KColors.card,
              style: FontStyle.italic,
            ),
          ),
        ],
      ],
    );
  }
}

/// A kana reading that shows its romaji when tapped.
class ReadingChip extends StatelessWidget {
  final String reading;
  final String? meaning;
  final TextStyle? style;
  const ReadingChip(this.reading, {super.key, this.meaning, this.style});

  @override
  Widget build(BuildContext context) {
    return Builder(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => showTip(context, RomajiTip(reading, meaning: meaning)),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 3),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: KColors.inkFaint, width: 1.5),
            ),
          ),
          child: AppSettings.instance.romaji
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      reading,
                      style: style ?? KText.serif(size: 19, height: 1.2),
                    ),
                    Text(
                      toRomaji(reading),
                      style: KText.mono(size: 11, color: KColors.inkSoft),
                    ),
                  ],
                )
              : Text(
                  reading,
                  style: style ?? KText.serif(size: 19, height: 1.2),
                ),
        ),
      ),
    );
  }
}
