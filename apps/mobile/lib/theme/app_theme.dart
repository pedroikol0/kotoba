import 'package:flutter/material.dart';

/// Kotoba's visual style: "vintage modern" paper. Widgets never hard-code
/// colours; they read them through [KColors], [KText] and [kt].
class KTheme {
  const KTheme({
    required this.name,
    required this.paper,
    required this.card,
    required this.ink,
    required this.inkSoft,
    required this.inkFaint,
    required this.line,
    required this.borderColor,
    required this.shadow,
    required this.accent,
    required this.n5,
    required this.n4,
    required this.n3,
    required this.n2,
    required this.n1,
    required this.again,
    required this.hard,
    required this.good,
    required this.easy,
    required this.border,
    required this.shadowOff,
    required this.radiusScale,
  });

  final String name;
  final Color paper, card, ink, inkSoft, inkFaint, line, borderColor, shadow;
  final Color accent;
  final Color n5, n4, n3, n2, n1;
  final Color again, hard, good, easy;
  final double border; // outline thickness
  final double shadowOff; // hard shadow offset
  final double radiusScale; // multiplies every corner radius
}

const paperTheme = KTheme(
  name: 'paper',
  paper: Color(0xFFF3EBDD),
  card: Color(0xFFFBF7EE),
  ink: Color(0xFF3A3631),
  inkSoft: Color(0xFF7A7268),
  inkFaint: Color(0xFFB5AB9C),
  line: Color(0xFFDDD2BD),
  borderColor: Color(0xFFDDD2BD),
  shadow: Color(0xFFD3C6AD),
  accent: Color(0xFFC8553D),
  n5: Color(0xFFBFD0B4),
  n4: Color(0xFFB8CDD6),
  n3: Color(0xFFF0DCA4),
  n2: Color(0xFFEBBFB5),
  n1: Color(0xFFCFC2DD),
  again: Color(0xFFEBBFB5),
  hard: Color(0xFFF0DCA4),
  good: Color(0xFFB8CDD6),
  easy: Color(0xFFBFD0B4),
  border: 1.4,
  shadowOff: 4,
  radiusScale: 1,
);

/// The active style.
const KTheme kt = paperTheme;

/// Scales a corner radius to the active style.
double kr(double v) => v * kt.radiusScale;

class KColors {
  KColors._();
  static Color get paper => kt.paper;
  static Color get card => kt.card;
  static Color get ink => kt.ink;
  static Color get inkSoft => kt.inkSoft;
  static Color get inkFaint => kt.inkFaint;
  static Color get line => kt.line;
  static Color get borderColor => kt.borderColor;
  static Color get shadow => kt.shadow;
  static Color get vermilion => kt.accent;
  static Color get again => kt.again;
  static Color get hard => kt.hard;
  static Color get good => kt.good;
  static Color get easy => kt.easy;

  static Color level(String jlpt) {
    switch (jlpt.toUpperCase()) {
      case 'N5':
        return kt.n5;
      case 'N4':
        return kt.n4;
      case 'N3':
        return kt.n3;
      case 'N2':
        return kt.n2;
      case 'N1':
        return kt.n1;
      default:
        return kt.line;
    }
  }
}

class KText {
  KText._();

  static const _fallback = [
    'Georgia',
    'Hiragino Mincho ProN',
    'Yu Mincho',
    'Noto Serif CJK JP',
    'Noto Serif JP',
    'serif',
  ];

  static TextStyle serif({
    double size = 16,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double? letterSpacing,
    double? height,
    FontStyle? style,
  }) {
    return TextStyle(
      fontFamily: 'ShipporiMincho',
      fontFamilyFallback: _fallback,
      fontSize: size,
      fontWeight: weight,
      color: color ?? KColors.ink,
      letterSpacing: letterSpacing,
      height: height,
      fontStyle: style,
    );
  }

  /// Small spaced capitals used for labels.
  static TextStyle label({Color? color, double size = 11}) => TextStyle(
    fontSize: size,
    fontWeight: FontWeight.w700,
    letterSpacing: 2.4,
    color: color ?? KColors.inkSoft,
  );
}

/// Surface with outline and hard offset shadow.
BoxDecoration paperDecoration({
  Color? color,
  double radius = 18,
  double? shadowOffset,
  Color? borderColor,
}) {
  final off = shadowOffset ?? kt.shadowOff;
  return BoxDecoration(
    color: color ?? KColors.card,
    borderRadius: BorderRadius.circular(kr(radius)),
    border: Border.all(
      color: borderColor ?? KColors.borderColor,
      width: kt.border,
    ),
    boxShadow: [
      BoxShadow(color: KColors.shadow, offset: Offset(off, off), blurRadius: 0),
    ],
  );
}

class AppTheme {
  AppTheme._();

  static ThemeData build(KTheme t) {
    final scheme = ColorScheme.fromSeed(
      seedColor: t.accent,
      brightness: Brightness.light,
    ).copyWith(surface: t.paper, primary: t.accent, onSurface: t.ink);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: Colors.transparent,
      fontFamily: 'ShipporiMincho',
      fontFamilyFallback: const [
        'Georgia',
        'Hiragino Mincho ProN',
        'Yu Mincho',
        'Noto Serif CJK JP',
        'Noto Serif JP',
        'serif',
      ],
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        foregroundColor: t.ink,
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(color: t.accent),
      dividerTheme: DividerThemeData(color: t.line, thickness: 1),
    );
  }
}

/// Page background: flat paper colour.
class KBackground extends StatelessWidget {
  final Widget child;
  const KBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) =>
      ColoredBox(color: kt.paper, child: child);
}

/// Plain icon button in the ink-soft colour.
class KIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  const KIconButton({super.key, required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon, color: KColors.inkSoft, size: 20),
      onPressed: onPressed,
    );
  }
}

/// Section label: vermilion small caps followed by a hairline rule.
class KSectionLabel extends StatelessWidget {
  final String text;
  const KSectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(text, style: KText.label(color: KColors.vermilion)),
        const SizedBox(width: 12),
        const Expanded(child: Divider(height: 1)),
      ],
    );
  }
}

/// A small pill tag.
class KSticker extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  const KSticker(this.text, {super.key, required this.color, this.size = 11});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: KText.label(color: KColors.ink, size: size),
      ),
    );
  }
}
