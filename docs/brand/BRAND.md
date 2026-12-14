# Brand

## Name

**Kippu** · きっぷ, "ticket". Written `Kippu` in Latin letters, `きっぷ` under
it in the logo. Never "KIPPU" in running text.

## Logo

| Variant | Use |
| --- | --- |
| Main: ツ over きっぷ (`principal-*`) | The signature: art, certificate, stickers |
| Line: ツ, Kippu, きっぷ (`horizontal-*`) | Narrow strips, such as the top bar; readers who do not know kana |
| Mark alone (`mark-*`, `app-icon`) | Icons and places where the name is already there |
| Badge (`badge-*`) | Profile pictures and round stamps |
| Solid ツ (`mark-small`) | Under 40 px |

`transparent-light` is the cream version for dark shirts and photos.

## Mark

The katakana **ツ**: the small *tsu* that gives きっぷ its double p. Heavy
outline and a hard shadow, the same as the app's cards. It also reads as a smile.

- One source: `apps/mobile/lib/brand/kippu_mark.dart`. Icons and art are
  exported from it; do not redraw it.
- Outline and shadow from 40 px up. Smaller, use the solid ツ.
- Ink on cream, or cream on ink. No other colours, no tilting, no stretching.
- Keep clear space around it of at least a quarter of its width.

## Colours

| Name | Hex | Use |
| --- | --- | --- |
| Ink | `#0A0A0A` | Lines, text |
| Cream | `#F6F3EC` | Icon and art backgrounds |
| Paper | `#FFFFFF` | Inside the app (light theme) |

## Dots

Halftone dots in eight layouts (`assets/patterns/`, painter in
`lib/brand/dots.dart`): rise, fall, corner, halo, sun, diagonal, wave, even. Ink
on cream or cream on ink. Behind solid boxes, never behind running text.

## Voice

Short, direct and kind. A missed day is forgiven. Play on the ticket (trip,
station, next stop) without overdoing it. Promise only what the app does: no
"fluent in 30 days", no claim of being official JLPT material.

Lines in use: "Um bilhete por dia." · "Próxima parada: N4." · "Devagar e sempre."

## Files

`assets/logo/` (logo variants), `assets/patterns/` (dots), `assets/marketing/`
(publicity pieces, proposals until approved), `assets/card/` (card art).
