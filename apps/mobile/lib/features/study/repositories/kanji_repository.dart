import 'kanji_meanings.dart';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../models/kanji.dart';

class KanjiRepository {
  // The files are big (several MB); parse each one once per run. A failed
  // load is not kept, so trying again works.
  static final _cache = <String, List<Kanji>>{};

  Future<List<Kanji>> loadJLPT(String level) async {
    await KanjiMeanings.load();
    final cached = _cache[level];
    if (cached != null) return List.of(cached);
    final loaded = await _load(level);
    _cache[level] = loaded;
    return List.of(loaded);
  }

  Future<List<Kanji>> _load(String level) async {
    try {
      final path = 'assets/kanji/${level.toLowerCase()}.json';
      debugPrint("Loading Kanjis from: $path");

      final jsonString = await rootBundle.loadString(path);
      final List<dynamic> json = jsonDecode(jsonString);

      final kanjis = json.map((item) => Kanji.fromJson(item)).toList();
      debugPrint("Loaded ${kanjis.length} kanjis successfully.");
      return kanjis;
    } catch (e, stack) {
      debugPrint("Error in KanjiRepository: $e");
      debugPrint(stack.toString());
      rethrow;
    }
  }
}
