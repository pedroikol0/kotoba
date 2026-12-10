import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

/// The Kotoba mark: a black seal with 言 and, beside it, the name with
/// ことば in wine underneath.
class KotobaLogo extends StatelessWidget {
  final double size;
  const KotobaLogo({super.key, this.size = 64});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: KColors.ink,
            borderRadius: BorderRadius.circular(size * 0.1),
          ),
          child: Text(
            '言',
            style: KText.serif(
              size: size * 0.56,
              weight: FontWeight.w500,
              color: KColors.paper,
              height: 1,
            ),
          ),
        ),
        SizedBox(width: size * 0.2),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Kotoba',
              style: KText.serif(
                size: size * 0.52,
                weight: FontWeight.w600,
                letterSpacing: -0.5,
                height: 1,
              ),
            ),
            SizedBox(height: size * 0.09),
            Text(
              'ことば',
              style: KText.serif(
                size: size * 0.2,
                color: KColors.vermilion,
                height: 1,
              ).copyWith(letterSpacing: size * 0.06),
            ),
          ],
        ),
      ],
    );
  }
}
