import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'features/notebook/content_text.dart';
import 'features/notebook/glossary.dart';
import 'features/settings/app_settings.dart';
import 'features/study/pages/level_selection_page.dart';
import 'features/tutorial/tutorial_page.dart';
import 'l10n/gen/app_localizations.dart';
import 'l10n/locale_controller.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  await Hive.openBox('srs_cards');
  await Hive.openBox('srs_meta');
  await Hive.openBox('review_log');

  final settings = AppSettings.instance;
  KLocale.instance.choice = settings.language;
  KLocale.instance.resolved = KLocale.resolve(
    KLocale.instance.choice == 'system'
        ? WidgetsBinding.instance.platformDispatcher.locale
        : Locale(KLocale.instance.choice),
  );
  KThemeController.instance.select(settings.themeName);
  kanaDigital = settings.kanaFont == 'digital';

  await Future.wait([Glossary.load(), ContentText.load()]);

  runApp(const KippuApp());
}

class KippuApp extends StatefulWidget {
  const KippuApp({super.key});

  @override
  State<KippuApp> createState() => _KippuAppState();
}

class _KippuAppState extends State<KippuApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // The device switched between light and dark.
  @override
  void didChangePlatformBrightness() {
    if (AppSettings.instance.themeName == 'system') {
      KThemeController.instance.select('system');
    }
  }

  // The device language changed (only matters when following the system).
  @override
  void didChangeLocales(List<Locale>? locales) {
    if (KLocale.instance.choice == 'system') setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        KThemeController.instance,
        KLocale.instance,
        AppSettings.instance,
      ]),
      builder: (context, _) => MaterialApp(
        onGenerateTitle: (_) => 'Kippu',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.build(kt),
        locale: KLocale.instance.forApp,
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        localeResolutionCallback: (device, supported) =>
            KLocale.resolve(KLocale.instance.forApp ?? device),
        builder: (context, child) {
          // Texts read the language from here, so keep it in step.
          KLocale.instance.resolved = Localizations.localeOf(context);
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: TextScaler.linear(
                AppSettings.effectiveTextScale(
                  MediaQuery.textScalerOf(context).scale(14) / 14,
                  AppSettings.instance.textScale,
                ),
              ),
            ),
            child: KBackground(child: child!),
          );
        },
        home: const FirstRun(child: LevelSelectionPage()),
      ),
    );
  }
}
