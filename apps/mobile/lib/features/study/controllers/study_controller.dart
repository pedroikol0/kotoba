import 'dart:math';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import '../enums/study_rating.dart';
import '../models/kanji.dart';
import '../repositories/kanji_repository.dart';

class StudyController extends ChangeNotifier {
  final KanjiRepository repository;
  late final Box _progressBox;

  StudyController(this.repository) {
    _progressBox = Hive.box('study_progress');
  }

  final List<Kanji> _queue = [];
  final List<Kanji> _history = [];
  
  StudyRating? _pendingRating;
  bool _loading = true;

  bool get isLoading => _loading;
  Kanji? get current => _queue.isEmpty ? null : _queue.first;

  int get currentIndex => _history.length;
  int get totalCards => _queue.length + _history.length;

  Future<void> load(String jlpt) async {
    _loading = true;
    notifyListeners();

    try {
      _queue.clear();
      _history.clear();
      _pendingRating = null;
      
      final kanjis = await repository.loadJLPT(jlpt);
      
      for (var kanji in kanjis) {
        final savedData = _progressBox.get(kanji.kanji);
        if (savedData != null && savedData is Map) {
          kanji.priority = savedData['priority'] ?? kanji.priority;
          kanji.reviewCount = savedData['reviewCount'] ?? kanji.reviewCount;
        }
      }

      _queue.addAll(kanjis);
      _queue.sort((a, b) => b.priority.compareTo(a.priority));
      
    } catch (e) {
      debugPrint("Error loading Kanjis: $e");
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void rateCurrent(StudyRating rating) {
    if (_queue.isEmpty) return;
    _pendingRating = rating;
    
    final kanji = _queue.first;
    kanji.lastRating = rating;
    kanji.reviewCount++;
    
    if (rating == StudyRating.easy) kanji.priority -= 20;
    if (rating == StudyRating.hard) kanji.priority += 20;

    _progressBox.put(kanji.kanji, {
      'priority': kanji.priority,
      'reviewCount': kanji.reviewCount,
    });
    
    notifyListeners();
  }

  void next() {
    if (_queue.isEmpty) return;

    final kanji = _queue.removeAt(0);
    _history.add(kanji);

    if (_pendingRating == null) {
      _queue.add(kanji);
    } else {
      int newIndex;
      switch (_pendingRating!) {
        case StudyRating.easy:
          newIndex = _queue.length - (Random().nextInt(max(1, (_queue.length * 0.1).floor())));
          break;
        case StudyRating.medium:
          newIndex = (_queue.length / 2).floor();
          break;
        case StudyRating.hard:
          newIndex = min(Random().nextInt(3) + 2, _queue.length);
          break;
      }
      newIndex = newIndex.clamp(0, _queue.length);
      _queue.insert(newIndex, kanji);
    }

    _pendingRating = null; 
    notifyListeners();
  }

  void previous() {
    if (_history.isEmpty) return;

    final kanji = _history.removeLast();
    _queue.remove(kanji);
    _queue.insert(0, kanji);
    
    _pendingRating = null;
    notifyListeners();
  }
}
