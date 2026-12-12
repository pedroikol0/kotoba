import 'dart:convert';
import 'package:hive/hive.dart';

/// Copies of everything you have learned, as text you can keep anywhere.
class ProgressBackup {
  ProgressBackup({Box? cards, Box? meta})
    : _cards = cards ?? Hive.box('srs_cards'),
      _meta = meta ?? Hive.box('srs_meta');

  final Box _cards;
  final Box _meta;

  static const _version = 1;

  /// Preferences and the chosen voice belong to the device, not the progress.
  static bool _isProgress(Object? key) {
    final k = key.toString();
    return !k.startsWith('s.') && k != 'voice';
  }

  /// All cards, the streak and the quiz results, as JSON.
  String export() => jsonEncode({
    'kotoba': _version,
    'cards': {for (final k in _cards.keys) '$k': _plain(_cards.get(k))},
    'meta': {
      for (final k in _meta.keys.where(_isProgress)) '$k': _plain(_meta.get(k)),
    },
  });

  /// Parses [text] as a backup. Throws [FormatException] when it is not one.
  static Map<String, dynamic> check(String text) {
    final Object? data;
    try {
      data = jsonDecode(text);
    } on FormatException {
      throw const FormatException('Not a Kotoba backup.');
    }
    if (data is! Map ||
        data['kotoba'] != _version ||
        data['cards'] is! Map ||
        data['meta'] is! Map) {
      throw const FormatException('Not a Kotoba backup.');
    }
    return data.cast<String, dynamic>();
  }

  /// Replaces the current progress with [text] (made by [export]). Returns
  /// the number of cards restored. Throws [FormatException] when [text] is
  /// not a Kotoba backup; nothing is changed in that case.
  Future<int> import(String text) async {
    final data = check(text);
    final cards = data['cards'] as Map;
    final meta = data['meta'] as Map;

    await _cards.clear();
    await _cards.putAll({for (final e in cards.entries) '${e.key}': e.value});
    await _meta.deleteAll(_meta.keys.where(_isProgress).toList());
    await _meta.putAll({
      for (final e in meta.entries.where((e) => _isProgress(e.key)))
        '${e.key}': e.value,
    });
    return cards.length;
  }

  /// Forgets all progress. Preferences are kept.
  Future<void> erase() async {
    await _cards.clear();
    await _meta.deleteAll(_meta.keys.where(_isProgress).toList());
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
