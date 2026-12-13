import 'package:hive/hive.dart';
import '../../core/safe_read.dart';
import 'glossary.dart';

/// A word the person chose to keep.
class SavedWord {
  const SavedWord({
    required this.word,
    required this.reading,
    required this.meaning,
    this.source = '',
    this.added = 0,
  });

  final String word;
  final String reading;

  /// English meaning, used for words the glossary does not cover.
  final String meaning;

  /// Where it was found: a story or a kanji.
  final String source;
  final int added;

  String get key => '$word|$reading';

  /// The meaning in the language of the interface when the glossary has it.
  String get localMeaning => Glossary.of(word, reading)?.meaning ?? meaning;
}

/// The notebook, kept with the progress so the backup carries it.
class NotebookRepository {
  NotebookRepository({Box? meta}) : _meta = meta ?? Hive.box('srs_meta');

  final Box _meta;
  static const _key = 'notebook';

  Map<String, Object?> _all() {
    final v = _meta.get(_key);
    return v is Map ? {for (final e in v.entries) '${e.key}': e.value} : {};
  }

  /// Newest first.
  List<SavedWord> words() {
    final out = [
      for (final v in _all().values)
        if (v is Map)
          SavedWord(
            word: '${v['word']}',
            reading: '${v['reading']}',
            meaning: '${v['meaning']}',
            source: '${v['source'] ?? ''}',
            added: readInt(v['added']) ?? 0,
          ),
    ];
    return out..sort((a, b) => b.added.compareTo(a.added));
  }

  bool contains(String word, String reading) =>
      _all().containsKey('$word|$reading');

  Future<void> save(SavedWord w, {DateTime? now}) => _meta.put(_key, {
    ..._all(),
    w.key: {
      'word': w.word,
      'reading': w.reading,
      'meaning': w.meaning,
      'source': w.source,
      'added': w.added != 0
          ? w.added
          : (now ?? DateTime.now()).millisecondsSinceEpoch,
    },
  });

  Future<void> remove(String word, String reading) =>
      _meta.put(_key, _all()..remove('$word|$reading'));
}
