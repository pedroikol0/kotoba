import 'dart:math';
import 'package:hive/hive.dart';
import 'package:kippu_srs/kippu_srs.dart';
import '../../../core/safe_read.dart';
import '../modules/module_repository.dart';
import '../modules/study_module.dart';
import '../repositories/srs_repository.dart';
import 'exam.dart';

/// Attempts at the level exams, and what passing one changes.
class ExamRepository {
  ExamRepository({Box? meta}) : _meta = meta ?? Hive.box('srs_meta');

  final Box _meta;

  static const key = 'exams';

  /// How long to wait after failing.
  static const cooldown = Duration(days: 3);

  /// The levels, easiest first.
  static const levels = ['N5', 'N4', 'N3', 'N2', 'N1'];

  /// Kanji taken as known come back after a month, spread over at least
  /// another one so that no day brings more than [reviewsPerDay] of them.
  static const firstReviewDays = 30, minSpreadDays = 30, reviewsPerDay = 10;

  /// Whether the exam of [level], or of a harder one, has been passed.
  bool passed(String level) {
    final all = _meta.get(key);
    if (all is! Map) return false;
    return levels
        .skip(levels.indexOf(level))
        .any((l) => all[l] is Map && (all[l] as Map)['passed'] == true);
  }

  /// The exams passed, easiest level first, for their certificates.
  List<({String level, int score, DateTime at})> get certificates {
    final all = _meta.get(key);
    if (all is! Map) return const [];
    return [
      for (final level in levels)
        if (all[level] case final Map v when v['passed'] == true)
          (
            level: level,
            score: readInt(v['best']) ?? 0,
            at: DateTime.fromMillisecondsSinceEpoch(readInt(v['at']) ?? 0),
          ),
    ];
  }

  /// When [level] can be tried again, or null if it can be now.
  DateTime? retryAt(String level, DateTime now) {
    final all = _meta.get(key);
    final v = all is Map ? all[level] : null;
    if (v is! Map || v['passed'] == true) return null;
    final at = readInt(v['at']);
    if (at == null) return null;
    final again = DateTime.fromMillisecondsSinceEpoch(at).add(cooldown);
    // A clock set back must not lock the exam for longer than the wait.
    final left = again.difference(now);
    return left > Duration.zero && left <= cooldown ? again : null;
  }

  /// Records [result]. Passing opens every N5 module and takes [kanji], all
  /// those up to the level, as known, except the ones answered wrong: those stay new, to be
  /// learned. Kanji already being studied are left as they are.
  Future<void> finish({
    required String level,
    required ExamResult result,
    required List<StudyModule> modules,
    required ModuleRepository moduleRepo,
    required SrsRepository srs,
    required Iterable<String> kanji,
    required DateTime now,
  }) async {
    final all = _meta.get(key);
    await _meta.put(key, {
      if (all is Map) ...all,
      level: {
        'at': now.millisecondsSinceEpoch,
        'passed': result.passed,
        'best': result.score,
      },
    });
    await srs.markStudied(now);
    if (!result.passed) return;

    for (final m in modules) {
      await moduleRepo.markPassed(m.id);
    }
    final missed = result.missed;
    final base = Scheduler().review(const SrsCard.fresh(), Rating.easy, now);
    final known = [
      for (final k in kanji)
        if (!missed.contains(k) && srs.get(k).isNew) k,
    ];
    final spread = max(minSpreadDays, (known.length / reviewsPerDay).ceil());
    var i = 0;
    for (final k in known) {
      final wait = Duration(days: firstReviewDays + i++ % spread);
      await srs.put(
        k,
        base.copyWith(stability: wait.inDays.toDouble(), due: now.add(wait)),
      );
    }
  }
}
