import 'dart:convert';
import 'package:hive/hive.dart';
import '../../../core/safe_read.dart';
import 'study_module.dart';

/// How well a module's quiz went.
class ModuleProgress {
  const ModuleProgress({
    this.passed = false,
    this.best = 0,
    this.attempts = 0,
    this.lastStory = -1,
  });

  final bool passed;
  final int best;
  final int attempts;
  final int lastStory;
}

/// The modules of a level, the progress through them, and what is unlocked.
///
/// Rule: module 1 is open; module N opens when the quiz of module N-1 is
/// passed. New kanji are only introduced from open modules.
class ModuleRepository {
  /// [loadAsset] reads a bundled text file (the app passes `rootBundle`'s).
  ModuleRepository({
    required Future<String> Function(String path) loadAsset,
    Box? meta,
    this.level = 'N5',
  }) : _load = loadAsset,
       _meta = meta ?? Hive.box('srs_meta');

  final Future<String> Function(String path) _load;
  final Box _meta;
  final String level;

  List<StudyModule>? _modules;
  int passMark = 5;

  Future<List<StudyModule>> load() async {
    if (_modules != null) return _modules!;
    try {
      final raw = await _load('assets/modules/${level.toLowerCase()}.json');
      final json = jsonDecode(raw) as Map<String, dynamic>;
      passMark = json['passMark'] as int? ?? 5;
      _modules = [
        for (final m in json['modules'] as List)
          StudyModule.fromJson(m as Map<String, dynamic>),
      ];
    } catch (_) {
      _modules = const [];
    }
    return _modules!;
  }

  ModuleProgress progress(String moduleId) {
    final all = _meta.get('modules');
    final v = all is Map ? all[moduleId] : null;
    if (v is! Map) return const ModuleProgress();
    return ModuleProgress(
      passed: v['passed'] == true,
      best: readInt(v['best']) ?? 0,
      attempts: readInt(v['attempts']) ?? 0,
      lastStory: readInt(v['last']) ?? -1,
    );
  }

  /// Records a finished quiz attempt.
  Future<void> record(String moduleId, int score, int storyIndex) async {
    final old = progress(moduleId);
    final all = Map<dynamic, dynamic>.from(
      _meta.get('modules') is Map ? _meta.get('modules') as Map : {},
    );
    all[moduleId] = {
      'passed': old.passed || score >= passMark,
      'best': score > old.best ? score : old.best,
      'attempts': old.attempts + 1,
      'last': storyIndex,
    };
    await _meta.put('modules', all);
  }

  /// Counts a module as passed without its quiz (the level exam).
  Future<void> markPassed(String moduleId) async {
    final old = progress(moduleId);
    if (old.passed) return;
    final all = Map<dynamic, dynamic>.from(
      _meta.get('modules') is Map ? _meta.get('modules') as Map : {},
    );
    all[moduleId] = {
      'passed': true,
      'best': old.best,
      'attempts': old.attempts,
      'last': old.lastStory,
    };
    await _meta.put('modules', all);
  }

  /// Forgets every quiz result (used by the test mode of the modules page).
  Future<void> resetProgress() => _meta.delete('modules');

  bool isUnlocked(List<StudyModule> modules, int index) =>
      index == 0 || progress(modules[index - 1].id).passed;

  bool allPassed(List<StudyModule> modules) =>
      modules.every((m) => progress(m.id).passed);

  /// Every blank of module [index] and the ones before it.
  List<Blank> poolUpTo(List<StudyModule> modules, int index) => [
    for (var i = 0; i <= index; i++)
      for (final s in modules[i].stories) ...s.blanks,
  ];

  /// Kanji of the modules that are open: where new cards may come from.
  Set<String> openKanji(List<StudyModule> modules) => {
    for (var i = 0; i < modules.length; i++)
      if (isUnlocked(modules, i)) ...modules[i].kanji,
  };
}
