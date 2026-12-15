import '../../../l10n/locale_controller.dart';
import '../../notebook/content_text.dart';
import '../../notebook/glossary.dart';

/// What a blank in a story asks for.
enum BlankType {
  /// Pick how the word is read.
  reading,

  /// Pick the kanji for a word shown in kana.
  kanji,

  /// Pick what the word means.
  meaning,
}

class Blank {
  const Blank({
    required this.word,
    required this.reading,
    required this._gloss,
    required this.type,
  });

  final String word;
  final String reading;
  final BlankType type;
  final String _gloss;

  /// What the word means, in the language of the interface.
  String get gloss => KLocale.instance.resolved.languageCode == 'en'
      ? _gloss
      : Glossary.of(word, reading)?.meaning ?? _gloss;
}

/// A piece of a story: plain text, or a blank to answer.
class Segment {
  const Segment.text(String this.text, [this.words = const []]) : blank = null;
  const Segment.blank(Blank this.blank) : text = null, words = const [];

  final String? text;
  final Blank? blank;

  /// [text] split into words and punctuation; empty when not annotated.
  final List<String> words;
}

class Story {
  Story({
    required this._title,
    required this._translation,
    required String raw,
    List<String> words = const [],
  }) : segments = parseStory(raw, words);

  final String _title;
  final String _translation;
  String get title => ContentText.of(_title);
  String get translation => ContentText.of(_translation);
  final List<Segment> segments;

  List<Blank> get blanks => [
    for (final s in segments)
      if (s.blank != null) s.blank!,
  ];
}

final _marker = RegExp(r'\[\[([^|\]]+)\|([^|\]]+)\|([^|\]]+)\|([rkm])\]\]');

/// Splits `text [[word|reading|gloss|r]] text` into segments.
/// [words] are the words between the blanks, in order.
List<Segment> parseStory(String raw, [List<String> words = const []]) {
  final out = <Segment>[];
  var next = 0;
  Segment plain(String text) {
    final mine = <String>[];
    var length = 0;
    while (next < words.length && length < text.length) {
      length += words[next].length;
      mine.add(words[next++]);
    }
    return Segment.text(text, mine.join() == text ? mine : const []);
  }

  var last = 0;
  for (final m in _marker.allMatches(raw)) {
    if (m.start > last) out.add(plain(raw.substring(last, m.start)));
    out.add(
      Segment.blank(
        Blank(
          word: m.group(1)!,
          reading: m.group(2)!,
          gloss: m.group(3)!,
          type: switch (m.group(4)) {
            'r' => BlankType.reading,
            'k' => BlankType.kanji,
            _ => BlankType.meaning,
          },
        ),
      ),
    );
    last = m.end;
  }
  if (last < raw.length) out.add(plain(raw.substring(last)));
  return out;
}

class StudyModule {
  const StudyModule({
    required this.id,
    required this._name,
    required this._blurb,
    required this.kanji,
    required this.stories,
  });

  final String id;
  final String _name;
  final String _blurb;
  String get name => ContentText.of(_name);
  String get blurb => ContentText.of(_blurb);
  final List<String> kanji;
  final List<Story> stories;

  factory StudyModule.fromJson(Map<String, dynamic> json) => StudyModule(
    id: json['id'] as String,
    name: json['name'] as String,
    blurb: json['blurb'] as String,
    kanji: List<String>.from(json['kanji'] as List),
    stories: [
      for (final s in json['stories'] as List)
        Story(
          title: s['title'] as String,
          translation: s['translation'] as String,
          raw: s['text'] as String,
          words: List<String>.from(s['words'] as List? ?? const []),
        ),
    ],
  );
}
