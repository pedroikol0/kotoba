import 'package:flutter/material.dart';
import '../theme/rebuild.dart';
import 'gen/app_localizations.dart';

/// The languages of the app, with the name each one calls itself.
const appLanguages = <(String, String)>[
  ('en', 'English'),
  ('zh', '中文（简体）'),
  ('hi', 'हिन्दी'),
  ('es', 'Español'),
  ('ar', 'العربية'),
  ('pt', 'Português'),
];

/// Which language the interface speaks. `choice` is "system" or a language
/// code; [resolved] is what is actually in use.
class KLocale extends ChangeNotifier {
  KLocale._();
  static final instance = KLocale._();

  String choice = 'system';

  /// Set by the app on every build, from the device when the choice is
  /// "system".
  Locale resolved = const Locale('en');

  /// The locale to give MaterialApp; null lets the device decide.
  Locale? get forApp => choice == 'system' ? null : Locale(choice);

  /// Latin scripts take wide letter spacing in labels; joined scripts
  /// (Arabic, Devanagari) would break apart with it.
  bool get spaced => const ['en', 'es', 'pt'].contains(resolved.languageCode);

  bool get isRtl => resolved.languageCode == 'ar';

  void select(String code) {
    choice = appLanguages.any((l) => l.$1 == code) ? code : 'system';
    notifyListeners();
    rebuildEverything();
  }

  /// Picks the supported language closest to [device].
  static Locale resolve(Locale? device) {
    final code = device?.languageCode;
    return Locale(appLanguages.any((l) => l.$1 == code) ? code! : 'en');
  }
}

/// The texts of the current language, usable anywhere (no context needed).
AppLocalizations get tr => lookupAppLocalizations(KLocale.instance.resolved);
