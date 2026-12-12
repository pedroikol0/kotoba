# Kotoba assets

PNG exports of the visual kit, rendered from the app's own widgets (3x scale).
Regenerate after changing the design:

    cd apps/mobile
    flutter test tool/export_assets_test.dart

| Folder | Files |
| --- | --- |
| `logo/` | `kotoba-logo`, `kotoba-logo-transparent`, `seal-ink`, `seal-paper` |
| `card/` | `card-front`, `card-back`, `glyph-bold`, `halftone-band`, `perforation`, `plates`, `answer-buttons` |

## Colour (black and white only)

| Name | Hex |
| --- | --- |
| paper / card | `#FFFFFF` |
| ink | `#0A0A0A` |
| ink soft | `#555555` |
| ink faint | `#9B9B9B` |
| line | `#D4D4D4` |
| N5 · N4 · N3 · N2 · N1 | `#F0F0F0` · `#DCDCDC` · `#C6C6C6` · `#AEAEAE` · `#959595` |

## Type

- **Shippori Mincho** (400 / 500 / 700): titles, readings, kanji. OFL.
- **IBM Plex Mono** (400 / 500 / 700): labels, numbers, technical detail. OFL.

Font files and licences: `apps/mobile/assets/fonts/`.

## Style

Hard 4 px ink frame, 7 px offset shadow, no rounded corners, no gradients.
The tear-off perforation (dashed line with a half-circle notch on each side)
sits at the same height on the front and the back of the card.
