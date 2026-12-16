# Spaced repetition

Scheduling lives in `packages/kippu_srs` (pure Dart, tested with `dart test`).

## The model

FSRS-4.5. Each card has a **stability** (days until recall drops to 90 %) and a
**difficulty** from 1 to 10.

- Recall: `R = (1 + 19/81 · t/S)^-0.5`.
- Next interval: the days until recall falls to the target, 90 % by default
  (80 to 95 % in Settings).
- The 17 default weights match the published FSRS-4.5 defaults, and
  `test/fsrs_reference_test.dart` checks the formulas written out apart.
- Ratings: Again, Hard, Good, Easy. Intervals are strictly increasing
  (hard < good < easy), at least 1 day and at most 36,500.
- A failed card comes back in 10 minutes (a setting: 1, 5, 10 or 30).

Deviations from the reference: no same-day short-term model (a failed new card
is initialised again by the next answer), elapsed time uses fractional days, and
the minimum interval is 1 day.

## The ladder

Before the model takes over, a new card is seen twice on its first day and then
1, 3 and 7 days after it is learned. A miss on the ladder starts it again.
"Easy", level exams and cards from before the ladder are not on it.

## The session

- The card offers two answers, Again (left) and Good (right). Hard and Easy stay
  in the scheduler; "I already know this one" and level exams use Easy.
- Due cards (before the end of today), at most 20 a day by default, plus new
  kanji (5 a day by default) in the room that is left.
- Order: reviews first (default), new first, or mixed.
- A missed card returns after a few others; a card seen for the first time
  returns at the end of the session.
- Swipe up skips; swipe down or the undo button restores the previous state,
  the history and the counters.
