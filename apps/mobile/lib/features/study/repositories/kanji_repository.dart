import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import '../models/kanji.dart';

class KanjiRepository {
  Future<List<Kanji>> loadJLPT(String level) async {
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
