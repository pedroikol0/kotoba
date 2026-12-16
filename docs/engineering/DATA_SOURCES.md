# Data sources

Kippu ships all its content inside the app. Nothing is fetched from these
sources at runtime, so there is no server. Content is built ahead of time by the
scripts in `tools/`.

## Kanji and words (done)

- **Source:** [kanjiapi.dev](https://kanjiapi.dev), which serves
  [KANJIDIC2](https://www.edrdg.org/wiki/index.php/KANJIDIC_Project) (kanji) and
  [JMdict](https://www.edrdg.org/wiki/index.php/JMdict-EDICT_Dictionary_Project)
  (words).
- **Licence:** both are by the Electronic Dictionary Research and Development
  Group, [CC BY-SA 4.0](https://www.edrdg.org/edrdg/licence.html). The app must
  show this credit, and derived data stays under the same licence.
- **Script:** `python3 tools/content/build_kanji.py [N5 N4 ...]` writes
  `apps/mobile/assets/kanji/n*.json`. Responses are cached in
  `tools/content/.cache/` (git-ignored), so re-runs are instant.
- **Levels:** the API's JLPT levels map directly to N5-N1 (79 / 166 / 367 / 367 /
  1232 kanji). There are no official JLPT lists; these are the community
  standard.
- **Words:** the API returns every word containing a kanji, so the script keeps
  up to 5 per kanji, ranked by JMdict frequency tags (`news1`, `ichi1`, `spec1`,
  `gai1`, `nfNN`), skipping words with no frequency evidence.
- **Hand-written entries** in `tools/content/curated/<level>.json` win over
  generated data for `examples`, `mnemonic`, `radical` and `words`.
- **Order:** within a level, kanji are sorted by newspaper frequency.

### Known gaps

- No radicals (the API doesn't provide them). Only curated entries have one.
- About 360 of the 2,211 kanji have fewer than 3 example sentences, and 196 (mostly rare N1 / name kanji) have none, because no sentence readable at their level uses them.
- Stroke order shows the strokes, not stroke *types* or common mistakes.
- `main_reading` is the first on'yomi, which isn't always the most useful
  reading for beginners (for example 何 shows か, not なに).

## Stroke order (done)

- **Source:** [KanjiVG](https://kanjivg.tagaini.net) by Ulrich Apel and
  contributors, fetched per kanji from the project's GitHub repository.
- **Licence:** [CC BY-SA 3.0](https://creativecommons.org/licenses/by-sa/3.0/).
  Attribution is required, and derived data stays under the same licence.
- **How:** `tools/content/strokes.py` extracts the SVG path of each stroke, in
  writing order, and `build_kanji.py` embeds them as `stroke_paths`. The app
  draws them with `StrokeOrderView` (`path_drawing` parses the path data).
- **Coverage:** all 2,211 kanji. For every kanji the number of strokes matches
  the KANJIDIC2 stroke count, which cross-checks the two sources.

## Example sentences (done)

- **Source:** [Tatoeba](https://tatoeba.org) bulk exports, per-language files
  from `https://downloads.tatoeba.org/exports/per_language/` (about 35 MB
  compressed): `jpn_sentences`, `jpn-eng_links`, `eng_sentences` and
  `jpn_transcriptions`. Unpack them into `tools/content/.cache/tatoeba/`
  (git-ignored) before running the build.
- **Licence:** [CC BY 2.0 FR](https://creativecommons.org/licenses/by/2.0/fr/).
  Each sentence keeps its Tatoeba id (`id`) so it can be linked to its page and
  author; the app shows "Tatoeba #id" under each one.
- **Picking** (`tools/content/sentences.py`): up to 3 per kanji, only sentences
  with no kanji harder than the target's level and none outside our N5-N1 set,
  6-40 characters, no Latin letters or digits, with an English translation and a
  furigana transcription. Sentences that use one of the kanji's common words
  score higher; very long ones, repeated "Tom/Mary" sentences and
  near-duplicates score lower.
- **Readings:** from Tatoeba's furigana transcriptions (`[俺|おれ]が...`), kept as
  `furigana` and flattened to a hiragana `reading`. Only transcriptions whose
  base text matches the sentence exactly are used. Transcriptions are
  user-contributed, so a reading can occasionally be wrong.
- **Hand-written examples** in `curated/` still win.

## Kanji meanings in other languages

`python3 tools/content/build_meanings.py path/to/kanjidic2.xml.gz` writes
`apps/mobile/assets/meanings/<lang>.json`. Spanish and Portuguese come from
KANJIDIC2 (CC BY-SA 4.0). Chinese, Hindi and Arabic are hand written in
`tools/content/curated/meanings.json` and cover N5.

## Written for this app

| Content | Where |
| --- | --- |
| N5 modules and stories (8 modules, 40 stories) | `tools/build_modules.py` writes `assets/modules/n5.json` |
| Guide notes (53, in six languages) | `tools/build_guide.py` writes `assets/guide/guide.json` |
| Level exam questions (N5 to N2) | `assets/exams/` |
| Kana memory stories and reading texts | `lib/features/kana/` |

Kana stroke order (`assets/kana/strokes.json`, 92 kana) comes from KanjiVG.
`tools/subset_fonts.py` cuts Shippori Mincho to the characters the app shows;
run it after adding Japanese text.

## Planned

| Need | Source | Licence | Notes |
|---|---|---|---|
| Sentence audio | Tatoeba `sentences_with_audio` | varies per recording | Some Japanese sentences have recordings. Licences differ per file, so check before use. |
| Vocabulary lists | JMdict + frequency tags | CC BY-SA 4.0 | For words beyond "words of a kanji". |
| Recorded audio | To be chosen | to check | The app uses the device's voices today (see below). |

## Credits the app must show

- Kanji and word data: KANJIDIC2 and JMdict, (c) Electronic Dictionary Research
  and Development Group, CC BY-SA 4.0.
- Stroke order: KanjiVG, (c) Ulrich Apel and contributors, CC BY-SA 3.0.
- Example sentences: Tatoeba contributors, tatoeba.org, CC BY 2.0 FR.
- Fonts: Shippori Mincho, IBM Plex Mono and M PLUS 1 Code, SIL Open Font License 1.1 (`apps/mobile/assets/fonts/`).

## Audio

Text-to-speech uses `flutter_tts` with the voices already installed on the device
or browser (ja-JP, rate 0.42). No audio files and no cost. Some browser voices are online ones; the voice
picker marks them. Speaker
buttons: kanji reading on the card back, each word, each example sentence.
Quality depends on the installed Japanese voice (iOS/Android ship good ones).

## Exam questions

Written for this app in the style of the JLPT (`apps/mobile/assets/exams/`), not
copied from real exams. They still need review by a strong Japanese reader.
