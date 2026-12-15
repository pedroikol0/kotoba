import 'dart:convert';
import 'package:hive/hive.dart';
import 'package:kippu_srs/kippu_srs.dart';

/// Copies of everything you have learned, as text you can keep anywhere.
class ProgressBackup {
  ProgressBackup({Box? cards, Box? meta})
    : _cards = cards ?? Hive.box('srs_cards'),
      _meta = meta ?? Hive.box('srs_meta');

  final Box _cards;
  final Box _meta;

  static const _version = 1;

  /// Marks the text as a backup of this app. Backups made while it was called
  /// Kotoba carry the old mark and are still read.
  static const _marker = 'kippu', _oldMarker = 'kotoba';

  /// Where the progress from before the last restore is kept.
  static const beforeKey = 'backup_before_restore';

  /// Preferences and the chosen voice belong to the device, not the progress.
  static bool _isProgress(Object? key) {
    final k = key.toString();
    return !k.startsWith('s.') && k != 'voice' && k != beforeKey;
  }

  /// All cards, the streak and the quiz results, as JSON.
  String export() => jsonEncode({
    _marker: _version,
    'cards': {for (final k in _cards.keys) '$k': _plain(_cards.get(k))},
    'meta': {
      for (final k in _meta.keys.where(_isProgress)) '$k': _plain(_meta.get(k)),
    },
  });

  /// Parses [text] as a backup. Throws [FormatException] when it is not one,
  /// or when any value in it is not of the type the app writes.
  static Map<String, dynamic> check(String text) {
    final Object? data;
    try {
      data = jsonDecode(text);
    } on FormatException {
      throw const FormatException('Not a Kippu backup.');
    }
    if (data is! Map ||
        (data[_marker] ?? data[_oldMarker]) != _version ||
        data['cards'] is! Map ||
        data['meta'] is! Map) {
      throw const FormatException('Not a Kippu backup.');
    }
    if (!(data['cards'] as Map).values.every(SrsCard.isValidJson) ||
        !(data['meta'] as Map).entries.every(_isValidMeta)) {
      throw const FormatException('The backup is damaged.');
    }
    return data.cast<String, dynamic>();
  }

  static bool _isValidMeta(MapEntry<dynamic, dynamic> e) {
    final k = '${e.key}';
    final v = e.value;
    bool optionalInt(Object? x) => x == null || x is int;
    bool optionalString(Object? x) => x == null || x is String;
    bool mapOfMaps(bool Function(Map<dynamic, dynamic>) ok) =>
        v is Map && v.values.every((x) => x is Map && ok(x));
    return switch (k) {
      'new_day' || 'bonus_day' || 'rev_day' => v is String,
      'new_count' || 'bonus_count' || 'rev_count' => v is int,
      'study_days' ||
      'skipped_kanji' => v is List && v.every((d) => d is String),
      'modules' => mapOfMaps(
        (m) =>
            (m['passed'] == null || m['passed'] is bool) &&
            optionalInt(m['best']) &&
            optionalInt(m['attempts']) &&
            optionalInt(m['last']),
      ),
      'notebook' => mapOfMaps(
        (m) =>
            m['word'] is String &&
            optionalString(m['reading']) &&
            optionalString(m['meaning']) &&
            optionalString(m['source']) &&
            optionalInt(m['added']),
      ),
      'exams' => mapOfMaps(
        (m) =>
            optionalInt(m['at']) &&
            optionalInt(m['best']) &&
            (m['passed'] == null || m['passed'] is bool),
      ),
      'kana_mastery' => v is Map && v.values.every((x) => x is int),
      // Keys added by later versions are kept as they are.
      _ => !k.startsWith('kana_best_') || v is int,
    };
  }

  /// Replaces the current progress with [text] (made by [export]). Returns
  /// the number of cards restored. Throws [FormatException] when [text] is
  /// not a sound Kippu backup; nothing is changed in that case. The progress
  /// being replaced is kept, so that [undoRestore] can bring it back.
  Future<int> import(String text) async {
    final data = check(text);
    await _meta.put(beforeKey, export());
    return _replace(data);
  }

  /// Whether there is progress from before a restore to go back to.
  bool get canUndoRestore => _meta.get(beforeKey) is String;

  /// Brings back the progress from before the last [import].
  Future<void> undoRestore() async {
    final before = _meta.get(beforeKey);
    if (before is! String) return;
    // Not checked: it goes back exactly as it was.
    await _replace(jsonDecode(before) as Map<String, dynamic>);
    await _meta.delete(beforeKey);
  }

  /// Writes the new values before dropping the old ones, so that stopping
  /// half way never leaves the device empty.
  Future<int> _replace(Map<String, dynamic> data) async {
    final cards = {
      for (final e in (data['cards'] as Map).entries) '${e.key}': e.value,
    };
    final meta = {
      for (final e in (data['meta'] as Map).entries)
        if (_isProgress(e.key)) '${e.key}': e.value,
    };

    await _cards.putAll(cards);
    await _cards.deleteAll(
      _cards.keys.where((k) => !cards.containsKey(k)).toList(),
    );
    await _meta.putAll(meta);
    await _meta.deleteAll(
      _meta.keys.where((k) => _isProgress(k) && !meta.containsKey(k)).toList(),
    );
    return cards.length;
  }

  /// Forgets all progress, including the copy kept by [import]. Preferences
  /// are kept.
  Future<void> erase() async {
    await _cards.clear();
    await _meta.deleteAll(
      _meta.keys.where((k) => _isProgress(k) || k == beforeKey).toList(),
    );
  }

  static Object? _plain(Object? v) {
    if (v is Map) {
      return {for (final e in v.entries) '${e.key}': _plain(e.value)};
    }
    if (v is List) {
      return [for (final e in v) _plain(e)];
    }
    return v;
  }
}
