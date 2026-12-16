# Data on the device

Hive, three boxes (IndexedDB in the browser). Everything is JSON-like values;
there is no schema version yet.

## `srs_cards`

One entry per kanji, keyed by the character. See `SrsCard` in
`packages/kippu_srs`; `SrsCard.isValidJson` says what is accepted.

## `review_log`

One entry per answer, keyed 0, 1, 2 …:
`[when (ms), kanji, rating 1-4, phase before, minutes since the last review,
minutes until due again]`.

## `srs_meta`

| Key | Holds |
| --- | --- |
| `s.<name>` | Preferences and first-run answers (belong to the device) |
| `voice` | Chosen voice |
| `new_day`, `new_count` | New kanji introduced today |
| `rev_day`, `rev_count` | Reviews answered today |
| `bonus_day`, `bonus_count` | Extra new kanji asked for today |
| `study_days` | Days with any study, for the streak |
| `skipped_kanji` | Kanji unticked on their level's page |
| `modules` | Quiz results per module |
| `exams` | Last level exam per level: when, passed, best score |
| `notebook` | Saved words |
| `kana_mastery`, `kana_best_*` | Kana dojo progress and best times |
| `celebrated_streak`, `celebrations_seen` | So that celebrations do not repeat |
| `backup_before_restore` | What the progress was before the last restore |

## Backups

Text on the clipboard: `{"kippu": 1, "cards": {...}, "meta": {...}, "log": [...]}`.
Every value is checked before anything is written. `log` is optional. Backups
made when the app was called Kotoba are marked `"kotoba": 1` and are still
accepted.

Preferences (`s.*`) and the voice are left out. That includes whether the kana
exam was passed, which is stored as `s.kanaExamPassed`.

Adding a key that carries progress means adding its check to
`ProgressBackup._isValidMeta`.
