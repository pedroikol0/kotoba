# Data on the device

Hive, two boxes. Everything is JSON-like values; there is no schema version yet.

## `srs_cards`

One entry per kanji, keyed by the character. See `SrsCard` in
`packages/kippu_srs`; `SrsCard.isValidJson` says what is accepted.

## `srs_meta`

| Key | Holds |
| --- | --- |
| `s.<name>` | Preferences (belong to the device, not to the progress) |
| `voice` | Chosen voice |
| `new_day`, `new_count` | New kanji introduced today |
| `bonus_day`, `bonus_count` | Extra allowance asked for today |
| `study_days` | Days with any study, for the streak |
| `modules` | Quiz results per module |
| `exams` | Last level exam per level: when, passed, best score |
| `notebook` | Saved words |
| `kana_mastery`, `kana_best_*` | Kana dojo progress and best times |
| `backup_before_restore` | What the progress was before the last restore |

## Backups

Text on the clipboard: `{"kippu": 1, "cards": {...}, "meta": {...}}`. Every value
is checked before anything is written. Backups made when the app was called
Kotoba are marked `"kotoba": 1` and are still accepted.

Adding a key that carries progress means adding its check to
`ProgressBackup._isValidMeta`.
