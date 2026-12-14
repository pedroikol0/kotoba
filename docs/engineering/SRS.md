# Spaced repetition

Scheduling lives in `packages/kippu_srs` (pure Dart, tested with `dart test`).

- Algorithm: FSRS-4.5 — retrievability `R = (1 + 19/81 · t/S)^-0.5`, next interval `S/FACTOR · (r^-2 − 1)`, target retention 90 %.
- The 17 default weights match the published FSRS-4.5 defaults (checked
  against the FSRS4Anki wiki), and `test/fsrs_reference_test.dart` verifies
  the initial stability/difficulty, recall and forget stability, hard/easy
  modifiers and difficulty update against the formulas written out apart.
- Known deviations from the reference: no same-day short-term model (a failed
  card just comes back in 10 min and a later answer re-initialises it), elapsed
  time uses fractional days instead of whole days, and the interval is forced
  to be at least 1 day and strictly increasing across hard/good/easy.
- Ratings: Again / Hard / Good / Easy. Learning step 10 min; intervals are
  forced strictly increasing (hard < good < easy), minimum 1 day, maximum 36 500.
- Storage (Hive, on device): box `srs_cards` (one JSON card per kanji) and
  `srs_meta` (daily new-card counter).
- Session (`StudyController`): due cards (due before end of today) + up to
  a daily limit of new kanji (10 by default, set in Settings). Lapsed/learning cards re-appear within 3 cards. Swipe
  up skips, swipe down / the undo button restores the previous state.
