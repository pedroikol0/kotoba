import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../../l10n/locale_controller.dart';

/// A word of the stories, with its meaning in each language of the app.
class GlossEntry {
  const GlossEntry(this.word, this.reading, this.meanings);

  final String word;
  final String reading;
  final Map<String, String> meanings;

  /// In the language of the interface, English when missing.
  String get meaning =>
      meanings[KLocale.instance.resolved.languageCode] ?? meanings['en'] ?? '';
}

/// The words of the module stories, built by tools/build_modules.py.
class Glossary {
  static final _byPair = <String, GlossEntry>{};
  static final _byWord = <String, GlossEntry>{};
  static Future<void>? _loading;

  static Future<void> load() => _loading ??= _read();

  static Future<void> _read() async {
    try {
      final rows = jsonDecode(
        await rootBundle.loadString('assets/modules/n5_glossary.json'),
      );
      for (final row in rows as List) {
        final e = GlossEntry(
          row[0] as String,
          row[1] as String,
          Map<String, String>.from(row[2] as Map),
        );
        _byPair['${e.word}|${e.reading}'] = e;
        _byWord.putIfAbsent(e.word, () => e);
      }
    } catch (e) {
      // Without the glossary the stories are plain text.
      debugPrint('No glossary: $e');
    }
  }

  /// The entry for [word], read as [reading] when given.
  static GlossEntry? of(String word, [String? reading]) =>
      reading == null ? _byWord[word] : _byPair['$word|$reading'];
}
