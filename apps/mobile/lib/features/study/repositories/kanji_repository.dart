import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/kanji.dart';

class KanjiRepository {
  Future<List<Kanji>> loadJLPT(String level) async {
    final jsonString =
    await rootBundle.loadString('assets/kanji/${level.toLowerCase()}.json');

    final List<dynamic> json = jsonDecode(jsonString);

    return json
        .map((item) => Kanji.fromJson(item))
        .toList();
  }
}