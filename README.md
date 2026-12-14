# Kippu · きっぷ

A calm, offline-first app for learning Japanese, from kana to the kanji of JLPT
N5–N1. *Kippu* means ticket: every level is a journey, and the cards, stamps and
tear-off lines of the interface are its tickets.

## What it does

- Spaced repetition (FSRS) over kanji, with words, example sentences, stroke
  order and on-device pronunciation.
- N5 split into modules, each closed by a short quiz over a story.
- Level exams (N5 to N2) for people who already know a level and want to skip it.
- A kana dojo: lessons, a time attack and the hiragana and katakana tables.
- A notebook of words saved from the stories.
- Six interface languages, light and dark themes.

No account and no server: everything runs on the device.

## Repository

| Path | What is there |
| --- | --- |
| `apps/mobile/` | The Flutter app (Android, iOS, web, macOS) |
| `packages/kippu_srs/` | Spaced repetition scheduler, pure Dart |
| `packages/kippu_kana/` | Kana tables and romaji conversion, pure Dart |
| `tools/` | Scripts that build the content shipped with the app |
| `assets/` | Logo files, card art and publicity pieces |
| `docs/` | Product, engineering and brand documents |

## Run it

```bash
cd apps/mobile
flutter pub get
flutter run
```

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

Kippu was called Kotoba until December 2026.
