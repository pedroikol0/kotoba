import 'package:flutter/material.dart';
import 'motion.dart';
import '../l10n/locale_controller.dart';
import 'rebuild.dart';

/// Kippu's visual style: black-and-white technical print. Widgets never hard-code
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
    this.dark = false,
  });

  final String name;
  final Color paper, card, ink, inkSoft, inkFaint, line, borderColor, shadow;
  final Color accent;
  final Color n5, n4, n3, n2, n1;
  final Color again, hard, good, easy;
  final double border; // outline thickness
  final double shadowOff; // hard shadow offset
  final double radiusScale; // multiplies every corner radius
  final bool dark; // drives the platform's own widgets (scrollbars, dialogs)
}

const paperTheme = KTheme(
  name: 'paper',
  paper: Color(0xFFFFFFFF),
  card: Color(0xFFFFFFFF),
  ink: Color(0xFF0A0A0A),
  inkSoft: Color(0xFF555555),
  inkFaint: Color(0xFF9B9B9B),
  line: Color(0xFFD4D4D4),
  borderColor: Color(0xFF0A0A0A),
  shadow: Color(0xFF0A0A0A),
  accent: Color(0xFF0A0A0A),
  n5: Color(0xFFF0F0F0),
  n4: Color(0xFFDCDCDC),
  n3: Color(0xFFC6C6C6),
  n2: Color(0xFFAEAEAE),
  n1: Color(0xFF959595),
  again: Color(0xFF0A0A0A),
  hard: Color(0xFFFFFFFF),
  good: Color(0xFFFFFFFF),
  easy: Color(0xFFFFFFFF),
  border: 2.5,
  shadowOff: 4,
  radiusScale: 0,
);

/// Reversed print: light ink on a near-black sheet.
const darkTheme = KTheme(
  name: 'dark',
  dark: true,
  paper: Color(0xFF111111),
  card: Color(0xFF1B1B1B),
  ink: Color(0xFFEDEDED),
  inkSoft: Color(0xFFA6A6A6),
  inkFaint: Color(0xFF6E6E6E),
  line: Color(0xFF3A3A3A),
  borderColor: Color(0xFFEDEDED),
  shadow: Color(0xFFEDEDED),
  accent: Color(0xFFEDEDED),
  n5: Color(0xFF262626),
  n4: Color(0xFF333333),
  n3: Color(0xFF404040),
  n2: Color(0xFF4F4F4F),
  n1: Color(0xFF616161),
  again: Color(0xFFEDEDED),
  hard: Color(0xFF1B1B1B),
  good: Color(0xFF1B1B1B),
  easy: Color(0xFF1B1B1B),
  border: 2.5,
  shadowOff: 4,
  radiusScale: 0,
);

/// Every style the user can pick, in the order they are listed.
const allThemes = [paperTheme, darkTheme];

KTheme themeNamed(String name) =>
    allThemes.firstWhere((t) => t.name == name, orElse: () => paperTheme);

/// The active style.
KTheme kt = paperTheme;

/// Switches the style of the running app. Colours are read from [kt] when a
/// widget is built, so after changing it every widget is rebuilt.
class KThemeController extends ChangeNotifier {
  KThemeController._();
  static final instance = KThemeController._();

  /// [name] is a style name, or "system" to follow the device.
  void select(String name) {
    if (name == 'system') {
      final dark =
          WidgetsBinding.instance.platformDispatcher.platformBrightness ==
          Brightness.dark;
      name = dark ? darkTheme.name : paperTheme.name;
    }
    kt = themeNamed(name);
    notifyListeners();
    rebuildEverything();
  }
}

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

/// Whether kana are drawn with the plain digital face instead of the brush
/// one. Read through [KText].
bool kanaDigital = true;

/// Switches the kana face of the running app.
void selectKanaFont(String name) {
  kanaDigital = name != 'mincho';
  rebuildEverything();
}

class KText {
  KText._();

  /// The main face for Japanese and prose. The digital face has kana only, so
  /// every other character comes from the next one in [fallback].
  static String get family => kanaDigital ? 'KanaDigital' : 'ShipporiMincho';

  static List<String> get fallback => [
    if (kanaDigital) 'ShipporiMincho',
    ..._fallback,
  ];

  static const _fallback = [
    'Georgia',
    'Hiragino Mincho ProN',
    'Yu Mincho',
    'Noto Serif CJK JP',
    'Noto Serif JP',
    'serif',
  ];

  /// Wide tracking only where the script allows it.
  static double? _spacing(double? v) => KLocale.instance.spaced ? v : null;

  static TextStyle serif({
    double size = 16,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double? letterSpacing,
    double? height,
    FontStyle? style,
  }) {
    return TextStyle(
      fontFamily: family,
      fontFamilyFallback: fallback,
      fontSize: size,
      fontWeight: weight,
      color: color ?? KColors.ink,
      letterSpacing: _spacing(letterSpacing),
      height: height,
      fontStyle: style,
    );
  }

  /// Monospaced text for labels, numbers and technical detail.
  static TextStyle mono({
    double size = 12,
    FontWeight weight = FontWeight.w400,
    Color? color,
    double? letterSpacing,
    double? height,
  }) {
    return TextStyle(
      fontFamily: 'PlexMono',
      fontFamilyFallback: [
        if (kanaDigital) 'KanaDigital',
        'ShipporiMincho',
        'Menlo',
        'Courier New',
        'monospace',
      ],
      fontSize: size,
      fontWeight: weight,
      color: color ?? KColors.ink,
      letterSpacing: _spacing(letterSpacing),
      height: height,
    );
  }

  /// Small spaced capitals used for labels.
  static TextStyle label({Color? color, double size = 11}) => mono(
    size: size,
    weight: FontWeight.w500,
    letterSpacing: 2,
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
      brightness: t.dark ? Brightness.dark : Brightness.light,
    ).copyWith(surface: t.paper, primary: t.accent, onSurface: t.ink);

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: Colors.transparent,
      fontFamily: KText.family,
      fontFamilyFallback: KText.fallback,
      pageTransitionsTheme: KPageTransitions.theme,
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
      dividerTheme: DividerThemeData(color: t.ink, thickness: 1),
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
        Text(text, style: KText.label(color: KColors.ink)),
        const SizedBox(width: 12),
        Expanded(child: Container(height: 2, color: KColors.ink)),
      ],
    );
  }
}

/// A small square tag with a hard outline.
class KSticker extends StatelessWidget {
  final String text;
  final Color color;
  final double size;
  const KSticker(this.text, {super.key, required this.color, this.size = 11});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: KColors.ink, width: 2),
      ),
      child: Text(
        text,
        style: KText.mono(
          size: size,
          weight: FontWeight.w700,
          letterSpacing: 1.5,
        ),
      ),
    );
  }
}
