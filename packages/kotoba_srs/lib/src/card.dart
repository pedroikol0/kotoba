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

  bool get isNew => phase == CardPhase.newCard;

  SrsCard copyWith({
    CardPhase? phase,
    double? stability,
    double? difficulty,
    DateTime? due,
    DateTime? lastReview,
    int? reps,
    int? lapses,
  }) =>
      SrsCard(
        phase: phase ?? this.phase,
        stability: stability ?? this.stability,
        difficulty: difficulty ?? this.difficulty,
        due: due ?? this.due,
        lastReview: lastReview ?? this.lastReview,
        reps: reps ?? this.reps,
        lapses: lapses ?? this.lapses,
      );

  Map<String, dynamic> toJson() => {
        'phase': phase.name,
        'stability': stability,
        'difficulty': difficulty,
        'due': due?.millisecondsSinceEpoch,
        'lastReview': lastReview?.millisecondsSinceEpoch,
        'reps': reps,
        'lapses': lapses,
      };

  factory SrsCard.fromJson(Map<dynamic, dynamic> json) {
    DateTime? date(Object? ms) =>
        ms is int ? DateTime.fromMillisecondsSinceEpoch(ms) : null;
    return SrsCard(
      phase: CardPhase.values.firstWhere(
        (p) => p.name == json['phase'],
        orElse: () => CardPhase.newCard,
      ),
      stability: (json['stability'] as num?)?.toDouble() ?? 0,
      difficulty: (json['difficulty'] as num?)?.toDouble() ?? 0,
      due: date(json['due']),
      lastReview: date(json['lastReview']),
      reps: (json['reps'] as int?) ?? 0,
      lapses: (json['lapses'] as int?) ?? 0,
    );
  }
}
