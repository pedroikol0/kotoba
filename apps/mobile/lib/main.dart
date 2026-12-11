import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'features/study/pages/level_selection_page.dart';
import 'theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  await Hive.openBox('srs_cards');
  await Hive.openBox('srs_meta');

  runApp(const KotobaApp());
}

class KotobaApp extends StatelessWidget {
  const KotobaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kotoba',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.build(kt),
      builder: (context, child) => KBackground(child: child!),
      home: const LevelSelectionPage(),
    );
  }
}
