/// How the learner rated a review.
enum Rating { again, hard, good, easy }

/// Where a card is in its life.
enum CardPhase {
  /// Never reviewed.
  newCard,

  /// Reviewed, but failed its first attempt: being learned.
  learning,

  /// Graduated; scheduled in days.
  review,

  /// Forgotten after being known: being relearned.
  relearning,
}

/// The memory state of one card. Immutable; the scheduler returns new ones.
class SrsCard {
  const SrsCard({
    this.phase = CardPhase.newCard,
    this.stability = 0,
    this.difficulty = 0,
    this.due,
    this.lastReview,
    this.reps = 0,
    this.lapses = 0,
    this.rung = 0,
  });

  /// A card that has never been reviewed.
  const SrsCard.fresh() : this();

  final CardPhase phase;

  /// Days for recall probability to fall to 90%.
  final double stability;

  /// 1 (easy) to 10 (hard).
  final double difficulty;
  final DateTime? due;
  final DateTime? lastReview;
  final int reps;
  final int lapses;

  /// Which of the scheduler's fixed early reviews the card is waiting for,
  /// from 1; 0 once it is off the ladder.
  final int rung;

  bool get isNew => phase == CardPhase.newCard;

  SrsCard copyWith({
    CardPhase? phase,
    double? stability,
    double? difficulty,
    DateTime? due,
    DateTime? lastReview,
    int? reps,
    int? lapses,
    int? rung,
  }) =>
      SrsCard(
        phase: phase ?? this.phase,
        stability: stability ?? this.stability,
        difficulty: difficulty ?? this.difficulty,
        due: due ?? this.due,
        lastReview: lastReview ?? this.lastReview,
        reps: reps ?? this.reps,
        lapses: lapses ?? this.lapses,
        rung: rung ?? this.rung,
      );

  Map<String, dynamic> toJson() => {
        'phase': phase.name,
        'stability': stability,
        'difficulty': difficulty,
        'due': due?.millisecondsSinceEpoch,
        'lastReview': lastReview?.millisecondsSinceEpoch,
        'reps': reps,
        'lapses': lapses,
        if (rung > 0) 'rung': rung,
      };

  /// Reads a stored card. A value of the wrong type is read as missing
  /// rather than failing.
  factory SrsCard.fromJson(Map<dynamic, dynamic> json) {
    int? integer(Object? v) => v is num && v.isFinite ? v.toInt() : null;
    double number(Object? v) => v is num && v.isFinite ? v.toDouble() : 0;
    DateTime? date(Object? v) {
      final ms = integer(v);
      return ms != null && ms.abs() <= _maxMillis
          ? DateTime.fromMillisecondsSinceEpoch(ms)
          : null;
    }

    return SrsCard(
      phase: CardPhase.values.firstWhere(
        (p) => p.name == json['phase'],
        orElse: () => CardPhase.newCard,
      ),
      stability: number(json['stability']),
      difficulty: number(json['difficulty']),
      due: date(json['due']),
      lastReview: date(json['lastReview']),
      reps: integer(json['reps']) ?? 0,
      lapses: integer(json['lapses']) ?? 0,
      rung: integer(json['rung']) ?? 0,
    );
  }

  /// The furthest time a [DateTime] can hold.
  static const _maxMillis = 8640000000000000;

  /// Whether [json] is a card as [toJson] writes it. Stricter than
  /// [SrsCard.fromJson]: use it to refuse outside data.
  static bool isValidJson(Object? json) {
    if (json is! Map) return false;
    bool number(Object? v) => v == null || (v is num && v.isFinite);
    bool date(Object? v) => v == null || (v is int && v.abs() <= _maxMillis);
    bool count(Object? v) => v == null || (v is int && v >= 0);
    return CardPhase.values.any((p) => p.name == json['phase']) &&
        number(json['stability']) &&
        number(json['difficulty']) &&
        date(json['due']) &&
        date(json['lastReview']) &&
        count(json['reps']) &&
        count(json['lapses']) &&
        count(json['rung']);
  }
}
