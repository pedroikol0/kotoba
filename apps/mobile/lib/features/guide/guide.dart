import 'dart:convert';
import 'package:flutter/services.dart';
import '../../l10n/locale_controller.dart';

/// One example of a topic: Japanese, how it sounds and what it means.
class GuideExample {
  const GuideExample(this.japanese, this.romaji, this._meaning);

  final String japanese;
  final String romaji;
  final Map<String, String> _meaning;

  String get meaning => _say(_meaning);
}

class GuideTopic {
  const GuideTopic({
    required this.id,
    required this.section,
    required this.glyph,
    required this._title,
    required this._body,
    required this.examples,
    this.art,
  });

  final String id;
  final String section;
  final String glyph;
  final Map<String, String> _title;
  final Map<String, String> _body;
  final List<GuideExample> examples;

  /// The drawing that goes with the note, if it has one.
  final String? art;

  String get title => _say(_title);
  String get body => _say(_body);
}

String _say(Map<String, String> texts) =>
    texts[KLocale.instance.resolved.languageCode] ?? texts['en'] ?? '';

/// The sections, in the order a beginner would read them.
const guideSections = [
  'start',
  'study',
  'history',
  'sounds',
  'writing',
  'foreign',
  'grammar',
  'curiosities',
  'advanced',
];

/// The notes on Japanese behind the (!) button, built by
/// tools/build_guide.py.
Future<List<GuideTopic>> loadGuide() async {
  final rows = jsonDecode(
    await rootBundle.loadString('assets/guide/guide.json'),
  );
  return [
    for (final t in rows as List)
      GuideTopic(
        id: t['id'] as String,
        art: t['art'] as String?,
        section: t['section'] as String,
        glyph: t['glyph'] as String,
        title: Map<String, String>.from(t['title'] as Map),
        body: Map<String, String>.from(t['body'] as Map),
        examples: [
          for (final e in t['examples'] as List)
            GuideExample(
              e['ja'] as String,
              e['romaji'] as String,
              Map<String, String>.from(e['meaning'] as Map),
            ),
        ],
      ),
  ];
}
