# Kippu · きっぷ



A calm app for learning Japanese, from the first kana to the kanji of JLPT
N5 to N1. *Kippu* means ticket: every level is a journey, and the cards, stamps
and tear-off lines of the interface are its tickets.

**Try it:** <https://pedroikol0.github.io/kotoba/>, in any browser, on a phone or
a computer. No account and no sign-up.

<!-- demo-video -->

> **Beta.** The guided path (modules, stories and quizzes) is complete for N5
> only. The other levels have their kanji, words, stroke order and level exams.

## What it does

**Starting from zero**

- A first-run tour that asks whether you can read kana. If not, hiragana comes
  first and Latin letters (romaji) are shown under the readings.
- A kana dojo: lessons line by line with memory stories and stroke order, short
  texts written only in kana, a time attack, the hiragana and katakana tables,
  and a 24-question exam.
- A guide to Japanese behind the **(!)** button: 53 short notes on writing,
  sounds, grammar, history and how to study.

**Studying every day**

- Spaced repetition over 2,211 kanji, with meanings, ON and KUN readings, common
  words, example sentences, animated stroke order and pronunciation by your device's
  voices.
- N5 in eight themed modules, each closed by a quiz over a short story. Tap any
  word of a story to see what it means.
- Level exams (N5 to N2) for people who already know a level and want to skip
  it, with a certificate to share.
- A notebook for saved words, free practice that leaves the schedule alone, a
  daily streak that forgives one missed day, and a short celebration at each
  milestone.

**Yours to adjust**

- Six interface languages (English, Portuguese, Spanish, Chinese, Hindi,
  Arabic), light and dark themes, text size, daily limits, card order, voice,
  vibration and reduced motion.
- Backup, restore and erase of your progress.

The full list is in [Features](docs/products/FEATURES.md).

## How it works

### A study session

1. The home screen shows what waits today: reviews that are due plus new kanji.
2. A card shows a kanji. Try to remember it, then tap to see the answer.
3. Drag it right if you remembered (**Good**) or left if you did not
   (**Again**). Swipe up to skip and down to undo.
4. A missed card comes back a few cards later. When the reviews are over, the
   new kanji start.

### When a kanji comes back

A new kanji is seen twice on its first day, then 1, 3 and 7 days later. After
that [FSRS](docs/engineering/SRS.md), a model of memory, decides: the better you
remember, the longer the gap. By default a day has at most 20 reviews and 5 new
kanji, and new ones only fill the room the reviews leave.

### What opens what

- The N5 modules open in order: passing a quiz (5 of 6) opens the next one.
- N4 to N1 open when every N5 module is passed, by quiz or by exam.
- A level exam has 35 questions. Passing takes 80 % overall and at least half of
  each part; after a failed try the wait is three days.

## Where it runs

| | |
| --- | --- |
| **Web** | The released version. It needs a connection to open: the page loads its engine and some fonts from Google's servers |
| **Android** | Built from this repository or with the *Build Android APK* workflow. Works offline and has a kanji-of-the-day widget. No public download yet |
| **iPhone and iPad** | Use the web version |

The repository also has iOS and macOS project folders; they are not released.

## Your data

There is no Kippu server, no account and no analytics. Progress is stored on the
device (in the browser, for the web version) and leaves it only if you copy a
backup or share a picture. Clearing the browser's data erases it, so keep a
backup.

## Repository

| Path | What is there |
| --- | --- |
| `apps/mobile/` | The Flutter app |
| `packages/kippu_srs/` | Spaced repetition scheduler, pure Dart |
| `packages/kippu_kana/` | Kana tables and romaji, pure Dart |
| `tools/` | Scripts that build the content shipped with the app |
| `assets/` | Logo files, card art and publicity pieces |
| `docs/` | Product, engineering and brand documents |

## Run it

```bash
cd apps/mobile
flutter pub get
flutter run
```

Tests, releases and content tools: [apps/mobile/README.md](apps/mobile/README.md).

## Documentation

- [Product](docs/products/PRODUCT.md) · [Features](docs/products/FEATURES.md) ·
  [Roadmap](docs/products/ROADMAP.md) · [Vision](docs/products/VISION.md)
- [Architecture](docs/engineering/ARCHITECTURE.md) ·
  [Domain](docs/engineering/DOMAIN.md) ·
  [Data on the device](docs/engineering/DATABASE.md) ·
  [Spaced repetition](docs/engineering/SRS.md) ·
  [Design system](docs/engineering/DESIGN_SYSTEM.md) ·
  [Principles](docs/engineering/TECHNICAL_PRINCIPLES.md) ·
  [Data sources](docs/engineering/DATA_SOURCES.md)
- [Brand](docs/brand/BRAND.md)
- [Audit](AUDITORIA_APP.md) of December 2026 (in Portuguese)

## Credits and licence

The code is [MIT](LICENSE). Kanji and words come from KANJIDIC2 and JMdict
(CC BY-SA 4.0), stroke order from KanjiVG (CC BY-SA 3.0), example sentences from
Tatoeba (CC BY 2.0 FR), and the fonts are under the SIL Open Font License.
Details in [Data sources](docs/engineering/DATA_SOURCES.md).

Kippu was called Kotoba until December 2026.
