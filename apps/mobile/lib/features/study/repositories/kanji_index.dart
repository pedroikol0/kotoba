import '../models/kanji.dart';
import 'kanji_repository.dart';

/// Every kanji of every level, by character. Loaded once, on first use.
class KanjiIndex {
  KanjiIndex._();
  static final KanjiIndex instance = KanjiIndex._();

  Future<Map<String, Kanji>>? _loading;

  Future<Map<String, Kanji>> load() => _loading ??= _build();

  Future<Map<String, Kanji>> _build() async {
    final repo = KanjiRepository();
    final map = <String, Kanji>{};
    for (final level in const ['N5', 'N4', 'N3', 'N2', 'N1']) {
      try {
        for (final k in await repo.loadJLPT(level)) {
          map.putIfAbsent(k.kanji, () => k);
        }
      } catch (_) {
        // A missing level just means fewer kanji can be looked up.
      }
    }
    return map;
  }
}
