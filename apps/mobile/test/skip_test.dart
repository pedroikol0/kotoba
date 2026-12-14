
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:kippu/features/settings/progress_backup.dart';
import 'package:kippu/features/study/modules/module_repository.dart';
import 'package:kippu/features/study/modules/session_planner.dart';
import 'package:kippu/features/study/repositories/kanji_repository.dart';
import 'package:kippu/features/study/repositories/srs_repository.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await Hive.openBox('srs_cards', bytes: Uint8List(0));
    await Hive.openBox('srs_meta', bytes: Uint8List(0));
  });

  test('unticked kanji stay out of sessions until ticked again', () async {
    final kanji = await KanjiRepository().loadJLPT('N5');
    final repo = ModuleRepository(loadAsset: rootBundle.loadString);
    final modules = await repo.load();
    final srs = SrsRepository();
    SessionPlan plan() => planSession(
      kanji: {'N5': kanji},
      modules: modules,
      repo: repo,
      srs: srs,
      newPerDay: 5,
      maxReviews: 100,
      now: DateTime(2026, 12, 14, 12),
    );
    final first = plan().fresh.first.kanji.kanji;

    await srs.setStudied([first], false);
    expect(plan().fresh.map((i) => i.kanji.kanji), isNot(contains(first)));

    // The whole first module left out: its quiz is what stands in the way.
    await srs.setStudied(modules.first.kanji, false);
    expect(plan().fresh, isEmpty);
    expect(plan().quizIndex, 0);

    // It travels with the backup, and ticking brings the kanji back.
    expect(ProgressBackup.check(ProgressBackup().export()), isNotNull);
    await srs.setStudied(modules.first.kanji, true);
    expect(plan().fresh.first.kanji.kanji, first);
  });
}
