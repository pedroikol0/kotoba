import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:kotoba_srs/kotoba_srs.dart';
import '../../../l10n/locale_controller.dart';
import '../../settings/app_settings.dart';
import '../models/kanji.dart';
import '../modules/module_repository.dart';
import '../modules/study_module.dart';
import '../repositories/kanji_repository.dart';
import '../repositories/srs_repository.dart';

const jlptLevels = ['N5', 'N4', 'N3', 'N2', 'N1'];

class _Item {
  _Item(this.kanji, this.card);
  final Kanji kanji;
  final SrsCard card;
}

class _Undo {
  _Undo(this.kanji, this.before, this.wasNew);
  final Kanji kanji;
  final SrsCard before;
  final bool wasNew;
}

/// Runs one study session: due reviews first, then new kanji (up to the
/// daily limit). Cards you miss come back later in the same session.
class StudyController extends ChangeNotifier {
  StudyController(
    this._kanjiRepo,
    this._srs, {
    Scheduler? scheduler,
    DateTime Function()? clock,
    int? newPerDay,
    AppSettings? settings,
    ModuleRepository? modules,
  }) : _modules = modules ?? ModuleRepository(loadAsset: rootBundle.loadString),
       _settings = settings ?? AppSettings.instance,
       _injectedScheduler = scheduler,
       _newPerDayOverride = newPerDay,
       _clock = clock ?? DateTime.now {
    _scheduler = scheduler ?? _fromSettings();
  }

  final KanjiRepository _kanjiRepo;
  final SrsRepository _srs;
  final ModuleRepository _modules;
  final AppSettings _settings;
  final Scheduler? _injectedScheduler;
  final int? _newPerDayOverride;
  late Scheduler _scheduler;
  final DateTime Function() _clock;

  int get newPerDay => _newPerDayOverride ?? _settings.newPerDay;

  Scheduler _fromSettings() => Scheduler(
    desiredRetention: _settings.retention,
    learningStep: Duration(minutes: _settings.learningStep),
  );

  final List<_Item> _queue = [];
  final List<_Undo> _undo = [];
  bool _loading = true;
  int _total = 0;
  int _answered = 0;
  int _newStarted = 0;
  String? _lockedModule;
  bool _loadFailed = false;

  /// The kanji files could not be read (not the same as "nothing due").
  bool get loadFailed => _loadFailed;

  bool get isLoading => _loading;
  bool get isFinished => !_loading && _queue.isEmpty;

  /// True when the session never had anything to do.
  bool get wasEmpty => _total == 0;

  Kanji? get current => _queue.isEmpty ? null : _queue.first.kanji;
  SrsCard? get currentCard => _queue.isEmpty ? null : _queue.first.card;

  int get remaining => _queue.length;
  int get total => _total;
  int get answered => _answered;
  int get newStarted => _newStarted;
  bool get canUndo => _undo.isNotEmpty;

  /// Why new kanji are being held back, if they are: the module quiz to pass.
  String? get lockedNote =>
      _lockedModule == null ? null : tr.lockedPassQuiz(_lockedModule!);

  /// When the current card would next appear for each answer.
  Map<Rating, Duration>? get previews =>
      _queue.isEmpty ? null : _scheduler.preview(_queue.first.card, _clock());

  /// Builds the session. [level] limits it to one JLPT level; null means
  /// every level (the "Today" session).
  Future<void> start({String? level}) async {
    _loading = true;
    // Preferences may have changed since the last session.
    _scheduler = _injectedScheduler ?? _fromSettings();
    _queue.clear();
    _undo.clear();
    _answered = 0;
    _newStarted = 0;
    notifyListeners();

    final now = _clock();
    final endOfToday = SrsRepository.endOfDay(now);
    final levels = level == null ? jlptLevels : [level];

    final modules = await _modules.load();
    final open = _modules.openKanji(modules);
    final n5Done = modules.isEmpty || _modules.allPassed(modules);
    final order = <String, int>{
      for (final m in modules)
        for (final k in m.kanji)
          k: modules.indexOf(m) * 100 + m.kanji.indexOf(k),
    };
    _lockedModule = null;
    _loadFailed = false;

    final due = <_Item>[];
    final fresh = <_Item>[];
    var budget = newPerDay - _srs.newToday(now);
    if (budget < 0) budget = 0;

    for (final lv in levels) {
      List<Kanji> kanjis;
      try {
        kanjis = await _kanjiRepo.loadJLPT(lv);
      } catch (_) {
        _loadFailed = true;
        continue;
      }
      // In N5, new kanji follow the order of the modules.
      if (lv == 'N5' && order.isNotEmpty) {
        kanjis.sort(
          (a, b) => (order[a.kanji] ?? 9999).compareTo(order[b.kanji] ?? 9999),
        );
      }
      for (final k in kanjis) {
        final card = _srs.get(k.kanji);
        if (card.isNew) {
          // Kanji of modules whose quiz is not passed yet stay closed.
          final locked = lv == 'N5'
              ? order.isNotEmpty && !open.contains(k.kanji)
              : !n5Done;
          if (locked) {
            _lockedModule ??= _noteFor(modules);
          } else if (fresh.length < budget) {
            fresh.add(_Item(k, card));
          }
        } else if (card.due != null && card.due!.isBefore(endOfToday)) {
          due.add(_Item(k, card));
        }
      }
    }
    due.sort((a, b) => a.card.due!.compareTo(b.card.due!));

    final cap = _settings.maxReviews;
    final reviews = cap > 0 && due.length > cap ? due.sublist(0, cap) : due;
    _queue.addAll(switch (_settings.order) {
      SessionOrder.dueFirst => [...reviews, ...fresh],
      SessionOrder.newFirst => [...fresh, ...reviews],
      SessionOrder.mixed => _mix(reviews, fresh),
    });
    _total = _queue.length;
    _loading = false;
    notifyListeners();
  }

  /// Spreads [fresh] evenly through [reviews], keeping each list's order.
  static List<_Item> _mix(List<_Item> reviews, List<_Item> fresh) {
    if (fresh.isEmpty || reviews.isEmpty) return [...reviews, ...fresh];
    final out = <_Item>[];
    final step = (reviews.length + fresh.length) / fresh.length;
    var r = 0, f = 0;
    for (var i = 0; i < reviews.length + fresh.length; i++) {
      final wantNew = f < fresh.length && i >= (f * step + step / 2).floor();
      if ((wantNew || r >= reviews.length) && f < fresh.length) {
        out.add(fresh[f++]);
      } else {
        out.add(reviews[r++]);
      }
    }
    return out;
  }

  /// The quiz that is holding back new kanji, once every kanji of its module
  /// has been learned (before that, the daily limit is the only brake).
  String? _noteFor(List<StudyModule> modules) {
    for (final m in modules) {
      if (_modules.progress(m.id).passed) continue;
      return _srs.seenAmong(m.kanji) >= m.kanji.length ? m.name : null;
    }
    return null;
  }

  /// Records an answer for the current card and moves on. Pass the [kanji]
  /// and [card] the person was looking at: an answer for a card that is no
  /// longer the current one (a second tap while it leaves the screen) is
  /// ignored. Both are needed: all new cards are alike, and a missed kanji
  /// can come back at once.
  void rate(Rating rating, {String? kanji, SrsCard? card}) {
    if (_queue.isEmpty) return;
    final first = _queue.first;
    if (kanji != null && kanji != first.kanji.kanji) return;
    if (card != null && !identical(card, first.card)) return;
    final item = _queue.removeAt(0);
    final now = _clock();
    final updated = _scheduler.review(item.card, rating, now);

    _srs.put(item.kanji.kanji, updated);
    final wasNew = item.card.isNew;
    if (wasNew) {
      _srs.setNewToday(now, _srs.newToday(now) + 1);
      _newStarted++;
    }
    _undo.add(_Undo(item.kanji, item.card, wasNew));
    _answered++;
    _srs.markStudied(now);

    // A card still being learned comes back after a few others.
    final stillLearning =
        updated.phase == CardPhase.learning ||
        updated.phase == CardPhase.relearning;
    if (stillLearning) {
      final at = _queue.length < 3 ? _queue.length : 3;
      _queue.insert(at, _Item(item.kanji, updated));
    }
    notifyListeners();
  }

  /// Puts the current card at the back of the session without answering it.
  void skip() {
    if (_queue.length < 2) return;
    _queue.add(_queue.removeAt(0));
    notifyListeners();
  }

  /// Takes back the last answer.
  void undo() {
    if (_undo.isEmpty) return;
    final last = _undo.removeLast();
    final now = _clock();

    _queue.removeWhere((i) => i.kanji.kanji == last.kanji.kanji);
    if (last.wasNew) {
      _srs.remove(last.kanji.kanji);
      _srs.setNewToday(now, _srs.newToday(now) - 1);
      _newStarted--;
    } else {
      _srs.put(last.kanji.kanji, last.before);
    }
    _queue.insert(0, _Item(last.kanji, last.before));
    _answered--;
    notifyListeners();
  }

  /// When the next card (after this session) comes due.
  DateTime? nextDue() => _srs.nextDue(_clock());
}
