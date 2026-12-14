# Design system

Black-and-white technical print. The interface is made of tickets.

## Rules

- Colours come from `KColors`, type from `KText`. No hex values in widgets
  (the brand art is the exception: `lib/brand/brand_colors.dart`).
- Heavy frames (4 px on tickets, 2 to 3 px on smaller pieces), hard offset
  shadows, square corners, no gradients.
- One filled (ink) action per screen; the rest are outlined.
- Layout must hold from 320 px wide, at text scale 1.6, in all six languages.
  `test/layout_test.dart` checks it: add new screens there.

## Pieces

| Widget | Use |
| --- | --- |
| `Ticket` | A framed card with an optional stub torn along a perforation |
| `Stamp` | A small label, filled when it matters |
| `StubButton` | The action on a stub |
| `framed()` | The frame and shadow for tiles, options and keys |
| `PerforationLine`, `ShadowNotch` | The tear-off line and its notches |
| `HalftoneBand` | Dot texture |
| `BoldGlyph` | A large heavy kanji or kana |
| `KSectionLabel` | A section heading with a rule |
| `KippuMark`, `KippuLogo` | The brand. See [Brand](../brand/BRAND.md) |

Type: Shippori Mincho for titles and Japanese, IBM Plex Mono for labels and
numbers, M PLUS 1 Code as the default kana typeface (the brush one is a setting).

The app has a page showing these: Settings, then the brand page.
