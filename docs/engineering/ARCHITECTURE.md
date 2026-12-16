# Architecture

One Flutter app and two pure Dart packages. No backend.

```
apps/mobile/lib
  main.dart        boot: Hive boxes, settings, locale, theme
  brand/           the mark, brand colours, dots, the brand page
  theme/           KTheme, KColors, KText: the only place colours live; motion
  l10n/            ARB files (en, zh, hi, es, ar, pt) and generated code
  core/            tolerant reading of stored values
  features/
    study/         cards, sessions, modules, quizzes, practice, level exams
    kana/          the kana dojo and the beginner's path
    guide/         the notes behind the (!) button
    tutorial/      the first-run tour
    notebook/      saved words and tappable story text
    celebrate/     full-screen moments at milestones
    share/         certificate and pictures sent to the system share sheet
    widget/        kanji of the day for the Android home screen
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
- Repositories and `AppSettings` are the doors to what is stored on the device.
- Content (kanji, modules, exam questions, meanings, guide, kana strokes) is
  read from `assets/` as JSON. Kana stories and texts are Dart code in
  `features/kana/`.

## An answer, end to end

1. `StudyController` takes the answer for the card on screen. An answer for a
   card that has already left (a second tap) is ignored.
2. The scheduler returns the new memory state, which is saved in `srs_cards`.
3. The answer is added to `review_log`, the day's counters are updated and the
   day counts for the streak.
4. A card still being learned goes back into the queue.

Undo reverses all of it.

## Native bridges

Two method channels, answered in `MainActivity.kt`, keep platform features
without plugins: `kippu/share` (the certificate image, through a `FileProvider`)
and `kippu/widget` (the app writes sixty days of kanji; `KanjiWidget.kt` reads
them, so the widget never runs Flutter). Sharing on the web is in
`features/share/share_web.dart`. iOS has neither.

Pronunciation uses `flutter_tts` on devices and the browser's speech synthesis
on the web.

## Release

| Workflow | When | What |
| --- | --- | --- |
| `pages.yml` | Every push to `master` | Builds the web app and publishes it on GitHub Pages |
| `apk.yml` | By hand | Builds an Android APK, signed with the debug key |

Neither runs the tests; run them before merging.
