# Architecture

One Flutter app and two pure Dart packages. No backend.

```
apps/mobile/lib
  main.dart        boot: Hive boxes, settings, locale, theme
  brand/           the mark, brand colours, the brand page
  theme/           KTheme, KColors, KText: the only place colours live
  l10n/            ARB files (en, zh, hi, es, ar, pt) and generated code
  core/            tolerant reading of stored values
  features/
    study/         cards, sessions, modules, quizzes, level exams
    kana/          the kana dojo
    notebook/      saved words and tappable story text
    settings/      preferences, backup and restore
packages/
  kippu_srs/       FSRS scheduler (no Flutter)
  kippu_kana/      kana tables, romaji
```

## Who decides what

- `packages/kippu_srs` decides **when** a card comes back.
- `features/study/modules/session_planner.dart` decides **what** a session holds.
  The home screen and the session both use it, so the numbers shown are the
  numbers studied.
- Repositories are the only code that reads or writes Hive.
- Content (kanji, modules, exam questions, meanings) is read from `assets/` as
  JSON; the scripts in `tools/` write it.

## Native bridges

Two method channels, answered in `MainActivity.kt`, keep platform features
without plugins: `kippu/share` (the certificate image, through a `FileProvider`)
and `kippu/widget` (the app writes sixty days of kanji; `KanjiWidget.kt` reads
them, so the widget never runs Flutter). Sharing on the web is in
`features/share/share_web.dart`. iOS has neither yet.
