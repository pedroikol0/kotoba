import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

/// The Kotoba mark: a vermilion stamp reading KO こ / TO と / BA ば,
/// romaji on the left and hiragana on the right.
class KotobaLogo extends StatelessWidget {
  final double size;
  const KotobaLogo({super.key, this.size = 76});

  static const _rows = [('KO', 'こ'), ('TO', 'と'), ('BA', 'ば')];

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: -0.05,
      child: Container(
        width: size,
        height: size,
        padding: EdgeInsets.symmetric(horizontal: size * 0.14),
        decoration: paperDecoration(
          color: KColors.vermilion,
          radius: size * 0.16,
          shadowOffset: 3,
          borderColor: KColors.vermilion,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (final (latin, kana) in _rows)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      latin,
                      style: KText.serif(
                        size: size * 0.2,
                        weight: FontWeight.w700,
                        color: KColors.card,
                        height: 1,
                      ).copyWith(letterSpacing: size * 0.02),
                    ),
                  ),
                  Text(
                    kana,
                    style: KText.serif(
                      size: size * 0.3,
                      weight: FontWeight.w600,
                      color: KColors.card,
                      height: 1,
                    ),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
