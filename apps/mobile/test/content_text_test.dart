import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kippu/features/notebook/content_text.dart';
import 'package:kippu/features/notebook/glossary.dart';
import 'package:kippu/features/study/modules/study_module.dart';
import 'package:kippu/features/study/modules/module_repository.dart';
import 'package:kippu/l10n/locale_controller.dart';
import 'package:hive/hive.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('every text of the N5 modules is there in every language', () async {
    await Glossary.load();
    await ContentText.load();
    final meta = await Hive.openBox('content_meta', bytes: Uint8List(0));
    final List<StudyModule> modules = await ModuleRepository(
      loadAsset: rootBundle.loadString,
      meta: meta,
    ).load();

    Iterable<String> texts() => [
      for (final m in modules) ...[
        m.name,
        m.blurb,
        for (final s in m.stories) ...[
          s.title,
          s.translation,
          for (final b in s.blanks) b.gloss,
        ],
      ],
    ];

    KLocale.instance.resolved = const Locale('en');
    final english = texts().toList();
    for (final lang in ['pt', 'es', 'zh', 'hi', 'ar']) {
      KLocale.instance.resolved = Locale(lang);
      final here = texts().toList();
      final left = [
        for (var i = 0; i < here.length; i++)
          if (here[i] == english[i]) english[i],
      ];
      // A number or a name may read the same; whole texts may not.
      expect(left.where((t) => t.length > 12), isEmpty, reason: lang);
    }
    KLocale.instance.resolved = const Locale('en');
    await Hive.close();
  });
}
