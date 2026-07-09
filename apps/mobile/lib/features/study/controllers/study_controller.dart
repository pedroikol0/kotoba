import 'package:flutter/material.dart';

import '../enums/study_rating.dart';
import '../models/kanji.dart';
import '../repositories/kanji_repository.dart';

class StudyController extends ChangeNotifier {
  final KanjiRepository repository;

  StudyController(this.repository);

  final List<Kanji> _queue = [];

  bool _loading = true;

  bool get isLoading => _loading;

  Kanji? get current =>
      _queue.isEmpty ? null : _queue.first;

  int get currentIndex => 0;

  int get totalCards => _queue.length;

  Future<void> load(String jlpt) async {
    _loading = true;
    notifyListeners();

    _queue.clear();

    final kanjis = await repository.loadJLPT(jlpt);

    _queue.addAll(kanjis);

    _loading = false;

    notifyListeners();
  }

  void rateCurrent(StudyRating rating) {
    final kanji = current;

    if (kanji == null) return;

    kanji.lastRating = rating;
    kanji.reviewCount++;

    switch (rating) {
      case StudyRating.easy:
        kanji.priority -= 30;
        break;

      case StudyRating.medium:
        kanji.priority -= 15;
        break;

      case StudyRating.hard:
        kanji.priority += 25;
        break;
    }

    if (kanji.priority < 5) {
      kanji.priority = 5;
    }

    notifyListeners();
  }

  void next() {
    if (_queue.isEmpty) return;

    final currentKanji = _queue.removeAt(0);

    _queue.sort(
          (a, b) => b.priority.compareTo(a.priority),
    );

    _queue.add(currentKanji);

    notifyListeners();
  }
}