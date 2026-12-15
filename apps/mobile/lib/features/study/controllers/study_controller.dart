import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:kippu_srs/kippu_srs.dart';
import '../../../l10n/locale_controller.dart';
import '../../settings/app_settings.dart';
import '../models/kanji.dart';
import '../modules/module_repository.dart';
import '../modules/session_planner.dart';
import '../modules/study_module.dart';
import '../repositories/kanji_repository.dart';
import '../repositories/srs_repository.dart';

const jlptLevels = ['N5', 'N4', 'N3', 'N2', 'N1'];

class _Undo {
  _Undo(
    this.kanji,
    this.before, {
    this.counted = false,
    this.right,
    this.added = const [],
    this.logKey,
  });
  final Kanji kanji;
  final SrsCard before;

  /// The answer used up one of today's new kanji.
  final bool counted;

  /// Whether the kanji was remembered, when the answer was one of today's
  /// reviews; null when it was not.
  final bool? right;

  /// Kanji the answer brought into the session.
  final List<String> added;

  /// Where the answer was written in the review history.
  final int? logKey;
}

/// The first reviews of a new kanji, in days after it is learned.
const earlyReviews = [1, 3, 7];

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
    ladder: earlyReviews,
  );

  final List<PlanItem> _queue = [];
  final List<_Undo> _undo = [];
  bool _loading = true;
  int _total = 0;
  int _answered = 0;
  int _newStarted = 0;
  int _right = 0;
  int _wrong = 0;
  SessionPlan _plan = const SessionPlan();
  List<StudyModule> _moduleList = const [];
  String? _level;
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

  /// Reviews of this session remembered and forgotten, on the first try.
  int get reviewsRight => _right;
  int get reviewsWrong => _wrong;

  /// How many new kanji are up, at the moment the last review is behind: the
  /// place for a pause. Zero at any other time.
  int get newAfterReviews {
    if (_loading || _right + _wrong == 0) return 0;
    if (_queue.isEmpty || !_queue.first.card.isNew) return 0;
    final now = _clock();
    if (_queue.any((i) => SrsRepository.isReview(i.card, now))) return 0;
    return _queue.where((i) => i.card.isNew).length;
  }

  bool get canUndo => _undo.isNotEmpty;

  /// Why new kanji are being held back, if they are.
  String? get lockedNote => switch (_plan.quizIndex) {
    final i? => tr.lockedPassQuiz(_moduleList[i].name),
    _ => _plan.levelLocked ? tr.levelLockedNote(_level!) : null,
  };

  /// The quiz that is holding back new kanji: its index in [modules].
  int? get quizIndex => _plan.quizIndex;
  List<StudyModule> get modules => _moduleList;
  ModuleRepository get moduleRepo => _modules;
  Map<String, List<Kanji>> _kanji = const {};

  SessionPlan _planNow() => planSession(
    kanji: _kanji,
    modules: _moduleList,
    repo: _modules,
    srs: _srs,
    newPerDay: newPerDay,
    maxReviews: _settings.maxReviews,
    now: _clock(),
  );

  /// Today's limit is what keeps the next kanji back, so there is something
  /// to "learn more" of.
  bool get canLearnMore => !_loading && _planNow().limitReached;

  bool get heavyDay => _srs.heavyDay(
    _clock(),
    newPerDay: newPerDay,
    maxReviews: _settings.maxReviews,
  );

  /// Allows a few more new kanji today and starts a session with them.
  Future<void> learnMore() async {
    await _srs.learnMore(_clock(), newPerDay: newPerDay);
    await start(level: _level);
  }

  /// There are new kanji left, but today's limit is used up.
  bool get limitReached => _plan.limitReached;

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
    _right = 0;
    _wrong = 0;
    notifyListeners();

    _level = level;
    _moduleList = await _modules.load();
    _loadFailed = false;

    final kanji = <String, List<Kanji>>{};
    for (final lv in level == null ? jlptLevels : [level]) {
      try {
        kanji[lv] = await _kanjiRepo.loadJLPT(lv);
      } catch (_) {
        _loadFailed = true;
        kanji[lv] = const [];
      }
    }
    _kanji = kanji;
    _plan = _planNow();
    _queue.addAll(switch (_settings.order) {
      SessionOrder.dueFirst => [..._plan.reviews, ..._plan.fresh],
      SessionOrder.newFirst => [..._plan.fresh, ..._plan.reviews],
      SessionOrder.mixed => _mix(_plan.reviews, _plan.fresh),
    });
    _total = _queue.length;
    _loading = false;
    notifyListeners();
  }

  /// Spreads [fresh] evenly through [reviews], keeping each list's order.
  static List<PlanItem> _mix(List<PlanItem> reviews, List<PlanItem> fresh) {
    if (fresh.isEmpty || reviews.isEmpty) return [...reviews, ...fresh];
    final out = <PlanItem>[];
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
    final logKey = _srs.logReview(
      at: now,
      kanji: item.kanji.kanji,
      rating: rating,
      before: item.card,
      after: updated,
    );
    final wasNew = item.card.isNew;
    if (wasNew) {
      _srs.setNewToday(now, _srs.newToday(now) + 1);
      _newStarted++;
    }
    final wasReview = SrsRepository.isReview(item.card, now);
    final right = wasReview ? rating != Rating.again : null;
    if (right != null) {
      _srs.setReviewsToday(now, _srs.reviewsToday(now) + 1);
      right ? _right++ : _wrong++;
    }
    _undo.add(
      _Undo(
        item.kanji,
        item.card,
        counted: wasNew,
        right: right,
        logKey: logKey,
      ),
    );
    _answered++;
    _srs.markStudied(now);

    // A card still being learned comes back after a few others.
    final stillLearning =
        updated.phase == CardPhase.learning ||
        updated.phase == CardPhase.relearning;
    if (stillLearning) {
      // A miss comes back after a few others; a first sight, at the end.
      final at = rating == Rating.again && _queue.length >= 3
          ? 3
          : _queue.length;
      _queue.insert(at, PlanItem(item.kanji, updated));
    }
    notifyListeners();
  }

  /// How long before a kanji you said you knew is checked.
  static const knownInterval = Duration(days: 30);

  /// Sets the current new kanji aside as one you already know: it does not
  /// use up today's limit, another takes its place, and it comes back in a
  /// month to make sure. [kanji] and [card] work as in [rate].
  void markKnown({String? kanji, SrsCard? card}) {
    if (_queue.isEmpty) return;
    final first = _queue.first;
    if (!first.card.isNew) return;
    if (kanji != null && kanji != first.kanji.kanji) return;
    if (card != null && !identical(card, first.card)) return;
    final item = _queue.removeAt(0);
    final now = _clock();
    _srs.put(
      item.kanji.kanji,
      _scheduler
          .review(item.card, Rating.easy, now)
          .copyWith(
            stability: knownInterval.inDays.toDouble(),
            due: now.add(knownInterval),
          ),
    );
    _srs.markStudied(now);

    final queued = {for (final i in _queue) i.kanji.kanji};
    final added = [
      for (final i in _planNow().fresh)
        if (!queued.contains(i.kanji.kanji)) i,
    ];
    _queue.addAll(added);
    _total += added.length;
    _undo.add(
      _Undo(
        item.kanji,
        item.card,
        added: [for (final i in added) i.kanji.kanji],
      ),
    );
    _answered++;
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

    _queue.removeWhere(
      (i) =>
          i.kanji.kanji == last.kanji.kanji ||
          last.added.contains(i.kanji.kanji),
    );
    _total -= last.added.length;
    _srs.unlogReview(last.logKey);
    if (last.before.isNew) {
      _srs.remove(last.kanji.kanji);
    } else {
      _srs.put(last.kanji.kanji, last.before);
    }
    if (last.counted) {
      _srs.setNewToday(now, _srs.newToday(now) - 1);
      _newStarted--;
    }
    if (last.right case final right?) {
      _srs.setReviewsToday(now, _srs.reviewsToday(now) - 1);
      right ? _right-- : _wrong--;
    }
    _queue.insert(0, PlanItem(last.kanji, last.before));
    _answered--;
    notifyListeners();
  }

  /// When the next card (after this session) comes due.
  DateTime? nextDue() => _srs.nextDue(_clock());
}
