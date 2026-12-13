import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../../../l10n/locale_controller.dart';
import '../models/kanji.dart';

/// Kanji meanings in the other languages of the app, built by
/// tools/content/build_meanings.py. English lives with the kanji itself.
class KanjiMeanings {
  static const languages = ['es', 'pt', 'zh', 'hi', 'ar'];

  static final _tables = <String, Map<String, List<String>>>{};
  static Future<void>? _loading;

  static Future<void> load() => _loading ??= _loadAll();

  static Future<void> _loadAll() async {
    for (final lang in languages) {
      try {
        final json = jsonDecode(
          await rootBundle.loadString('assets/meanings/$lang.json'),
        );
        _tables[lang] = {
          for (final e in (json as Map).entries)
            '${e.key}': List<String>.from(e.value as List),
        };
      } catch (e) {
        // Without the file that language reads the English meanings.
        debugPrint('No kanji meanings for $lang: $e');
      }
    }
  }

  /// The meanings of [kanji] in [lang], or null when there is no translation.
  static List<String>? of(String kanji, String lang) => _tables[lang]?[kanji];
}

extension LocalMeanings on Kanji {
  /// The meanings in the language of the interface, English when missing.
  List<String> get localMeanings =>
      KanjiMeanings.of(kanji, KLocale.instance.resolved.languageCode) ??
      meanings;
}
