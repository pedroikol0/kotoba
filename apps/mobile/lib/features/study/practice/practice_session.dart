import 'dart:math';

import '../models/kanji.dart';

/// A run of free practice: the chosen kanji in any order, the missed ones
/// coming back until they are known. It never touches the review schedule.
class PracticeSession {
  PracticeSession(List<Kanji> kanji, {Random? random})
    : total = kanji.length,
      _queue = [...kanji]..shuffle(random ?? Random());

  /// How many kanji were chosen.
  final int total;

  final List<Kanji> _queue;

  /// The kanji answered "again" at least once.
  final missed = <Kanji>[];

  /// Cards shown so far.
  int turns = 0;

  /// How soon a missed kanji comes back.
  static const comeBack = 3;

  Kanji? get current => _queue.isEmpty ? null : _queue.first;
  bool get isDone => _queue.isEmpty;
  int get remaining => _queue.length;
  int get known => total - _queue.length;

  void answer({required bool knew}) {
    if (_queue.isEmpty) return;
    final kanji = _queue.removeAt(0);
    turns++;
    if (knew) return;
    if (!missed.contains(kanji)) missed.add(kanji);
    _queue.insert(min(comeBack, _queue.length), kanji);
  }

  /// Puts the card at the back without answering it.
  void skip() {
    if (_queue.length < 2) return;
    turns++;
    _queue.add(_queue.removeAt(0));
  }
}
