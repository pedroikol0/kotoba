# Kippu assets

PNG files rendered from the app's own code, so they match it. Do not edit them by
hand; change the source and run again from `apps/mobile`:

```bash
flutter test tool/export_brand_test.dart      # logo/, patterns/, icons, widget preview
flutter test tool/export_assets_test.dart     # card/
flutter test tool/export_marketing_test.dart  # marketing/
```

| Folder | Files |
| --- | --- |
| `logo/` | `principal-*`, `horizontal-*`, `mark-*` (cream, ink, transparent, transparent-light), `badge-*`, `app-icon`, `mark-small` |
| `patterns/` | `dots-<layout>-<ink or cream>`, transparent |
| `card/` | `card-front`, `card-back`, `glyph-bold`, `halftone-band`, `perforation`, `plates`, `answer-buttons` |
| `marketing/` | Proposals for publicity, awaiting approval |

Brand rules: [docs/brand/BRAND.md](../docs/brand/BRAND.md).
