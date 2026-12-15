import 'package:hive/hive.dart';

import '../../brand/dots.dart';
import '../../l10n/locale_controller.dart';
import '../study/repositories/srs_repository.dart';

/// The looks a celebration can take.
enum Celebration {
  /// Stickers fly in around the mark.
  stickers(Dots.rise),

  /// A phrase in a box over a halo of dots.
  quote(Dots.halo),

  /// The same at night, the dots in waves.
  night(Dots.wave, dark: true),

  /// A stamp comes down hard.
  stamp(Dots.sun),

  /// A ticket is punched.
  punch(Dots.corner),

  /// The departure board of a station flips to the cheer.
  board(Dots.even, dark: true),

  /// Kana fall like confetti.
  rain(Dots.fall),

  /// A train of tickets pulls in.
  train(Dots.diagonal),

  /// The day's mark rises like a sun.
  sunrise(Dots.rise);

  const Celebration(this.dots, {this.dark = false});

  final Dots dots;

  /// Drawn with the colours of the theme swapped.
  final bool dark;
}

/// Something worth celebrating, with what to say about it.
class Moment {
  const Moment({
    required this.title,
    required this.detail,
    required this.glyph,
    required this.cheer,
    required this.looks,
    this.shareable = true,
  });

  final String title, detail;

  /// Whether the picture can be shared. Finishing the day's cards happens
  /// every day, so it is kept for the milestones.
  final bool shareable;

  /// A short mark for the art: one or two characters.
  final String glyph;

  /// A Japanese cheer, in kana.
  final String cheer;

  /// The looks that suit it; they take turns.
  final List<Celebration> looks;

  static Moment review(int cards) => Moment(
    title: tr.celReviewTitle,
    detail: tr.celReviewDetail(cards),
    glyph: '完',
    cheer: 'おつかれ',
    shareable: false,
    looks: const [
      Celebration.stickers,
      Celebration.sunrise,
      Celebration.train,
      Celebration.quote,
      Celebration.rain,
    ],
  );

  static Moment quiz(String module) => Moment(
    title: tr.celQuizTitle,
    detail: tr.celQuizDetail(module),
    glyph: '良',
    cheer: 'やったね',
    looks: const [
      Celebration.stamp,
      Celebration.punch,
      Celebration.stickers,
      Celebration.rain,
      Celebration.board,
    ],
  );

  static Moment exam(String level) => Moment(
    title: tr.celExamTitle(level),
    detail: tr.celExamDetail,
    glyph: '合格',
    cheer: 'ごうかく',
    looks: const [Celebration.stamp, Celebration.punch, Celebration.night],
  );

  /// The dojo's time attack, played to the end.
  static Moment challenge(String time) => Moment(
    title: tr.celKanaTitle,
    detail: tr.celKanaDetail(time),
    glyph: '仮',
    cheer: 'できた',
    looks: const [Celebration.rain, Celebration.stickers, Celebration.board],
  );

  static Moment record(String time) => Moment(
    title: tr.celRecordTitle,
    detail: tr.celRecordDetail(time),
    glyph: '速',
    cheer: 'はやい',
    looks: const [Celebration.night, Celebration.train, Celebration.board],
  );

  static Moment streak(int days) => Moment(
    title: tr.celStreakTitle(days),
    detail: tr.celStreakDetail,
    glyph: '$days',
    cheer: 'つづいた',
    looks: const [
      Celebration.quote,
      Celebration.night,
      Celebration.sunrise,
      Celebration.train,
    ],
  );
}

/// Streaks worth stopping for.
const streakMarks = {3, 7, 14, 30, 50, 100, 200, 365};

/// The streak to celebrate right now, once on the day it is reached.
Future<int?> reachedStreak(SrsRepository srs, Box meta, DateTime now) async {
  final days = srs.streak(now);
  if (!streakMarks.contains(days)) return null;
  final key = '$days ${now.year}-${now.month}-${now.day}';
  if (meta.get('celebrated_streak') == key) return null;
  await meta.put('celebrated_streak', key);
  return days;
}

/// The next of the looks of [moment], so the same one is not seen twice in a
/// row.
Future<Celebration> nextLook(Moment moment, Box meta) async {
  final v = meta.get('celebrations_seen');
  final seen = v is int && v >= 0 ? v : 0;
  await meta.put('celebrations_seen', seen + 1);
  return moment.looks[seen % moment.looks.length];
}
