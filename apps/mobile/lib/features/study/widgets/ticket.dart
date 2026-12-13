import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';
import 'card_parts.dart';

/// The study card's shape for the home page: a heavy frame with a hard shadow,
/// torn across by the perforation when there is a [stub].
class Ticket extends StatelessWidget {
  const Ticket({super.key, required this.body, this.stub, this.shadow = 6});

  final Widget body;
  final Widget? stub;
  final double shadow;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      color: KColors.card,
      border: Border.all(color: KColors.ink, width: cardFrameWidth),
      boxShadow: [
        BoxShadow(
          color: KColors.ink,
          offset: Offset(shadow, shadow),
          blurRadius: 0,
        ),
      ],
    ),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        body,
        if (stub case final stub?) ...[
          Stack(
            clipBehavior: Clip.none,
            children: [
              const PerforationLine(),
              Positioned(
                // The line stops inside the frame.
                right: -(cardFrameWidth + shadow),
                top: 0,
                child: ShadowNotch(shadow),
              ),
            ],
          ),
          stub,
        ],
      ],
    ),
  );
}

/// The frame of the smaller pieces that sit beside tickets: heavy rule and
/// hard shadow, black when [filled].
BoxDecoration framed({
  bool filled = false,
  double width = 3,
  double shadow = 4,
  Color? color,
}) => BoxDecoration(
  color: color ?? (filled ? KColors.ink : KColors.card),
  border: Border.all(color: KColors.ink, width: width),
  boxShadow: [
    if (shadow > 0)
      BoxShadow(
        color: KColors.ink,
        offset: Offset(shadow, shadow),
        blurRadius: 0,
      ),
  ],
);

/// A stamped label, black when [filled].
class Stamp extends StatelessWidget {
  const Stamp(this.text, {super.key, this.filled = false});

  final String text;
  final bool filled;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
    decoration: BoxDecoration(
      color: filled ? KColors.ink : KColors.card,
      border: Border.all(color: KColors.ink, width: 2),
    ),
    child: Text(
      text.toUpperCase(),
      style: KText.mono(
        size: 11,
        weight: FontWeight.w700,
        letterSpacing: 1.5,
        color: filled ? KColors.card : KColors.ink,
      ),
    ),
  );
}

/// The action on a ticket's stub: a boxed line with an arrow.
class StubButton extends StatelessWidget {
  const StubButton(this.text, {super.key, this.filled = false});

  final String text;
  final bool filled;

  @override
  Widget build(BuildContext context) {
    final color = filled ? KColors.card : KColors.ink;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: filled ? KColors.ink : KColors.card,
        border: Border.all(color: KColors.ink, width: 3),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text.toUpperCase(),
              style: KText.mono(
                size: 12,
                weight: FontWeight.w700,
                letterSpacing: 2.5,
                color: color,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Icon(Icons.arrow_forward, size: 18, color: color),
        ],
      ),
    );
  }
}
