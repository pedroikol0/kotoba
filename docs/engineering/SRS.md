# Spaced repetition

Scheduling lives in `packages/kotoba_srs` (pure Dart, tested with `dart test`).

- Algorithm: FSRS-4.5 — retrievability `R = (1 + 19/81 · t/S)^-0.5`, next interval `S/FACTOR · (r^-2 − 1)`, target retention 90 %.
- **The 17 default weights were written from memory. Verify them against the
  reference FSRS-4.5 implementation before trusting long-term intervals.**
- Ratings: Again / Hard / Good / Easy. Learning step 10 min; intervals are
  forced strictly increasing (hard < good < easy), minimum 1 day, maximum 36 500.
- Storage (Hive, on device): box `srs_cards` (one JSON card per kanji) and
  `srs_meta` (daily new-card counter).
- Session (`StudyController`): due cards (due before end of today) + up to
  10 new kanji per day. Lapsed/learning cards re-appear within 3 cards. Swipe
  up skips, swipe down / the undo button restores the previous state.
