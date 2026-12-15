import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import '../../l10n/locale_controller.dart';

/// The English texts of the N5 content (module and story names, what a story
/// says, the word on a card) in the other languages of the app. Built by hand;
/// whatever is not here stays in English.
class ContentText {
  static var _table = <String, Map<String, String>>{};

  static Future<void> load() async {
    try {
      final json =
          jsonDecode(await rootBundle.loadString('assets/modules/n5_text.json'))
              as Map<String, dynamic>;
      _table = {
        for (final e in json.entries)
          e.key: Map<String, String>.from(e.value as Map),
      };
    } catch (e) {
      debugPrint('No translated content: $e');
    }
  }

  /// [english] in the language of the interface.
  static String of(String english) =>
      _table[english]?[KLocale.instance.resolved.languageCode] ?? english;
}
