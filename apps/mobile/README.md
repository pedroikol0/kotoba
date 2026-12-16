# Kippu (app)

The Flutter app. All content ships with it and progress is stored on the device.
What it does: [Features](../../docs/products/FEATURES.md). How it is built:
[Architecture](../../docs/engineering/ARCHITECTURE.md).

Needs the Flutter stable channel (Dart 3.12 or newer).

## Everyday commands

```bash
flutter pub get
flutter gen-l10n          # after editing lib/l10n/*.arb
flutter analyze
flutter test              # includes layout at many sizes, a few minutes
flutter run
```

The packages have their own tests:

```bash
cd ../../packages/kippu_srs && dart test
cd ../../packages/kippu_kana && dart test
```

## Builds

```bash
flutter build web --release
flutter build apk --release
```

The web version is published by GitHub Actions on every push to `master`, with
`--base-href /<repository>/`.

The Android application id is `com.visiote.kippu`. It is permanent: changing it
makes Android treat the app as another one, and the progress is lost.

Release builds are signed with the upload key in `~/.kippu-signing/` (outside the
repository, back it up). `android/key.properties`, which is git-ignored, points to
it:

```
storeFile=/Users/<you>/.kippu-signing/kippu-upload.p12
storePassword=...
keyPassword=...
keyAlias=kippu
```

Without that file the build falls back to the debug key, so other machines and CI
still work. An APK signed with the debug key cannot update one signed with the
upload key.

## Art

The brand art is rendered from the app's own code:

```bash
flutter test tool/export_brand_test.dart      # icons, splash, favicon, logos, dots
flutter test tool/export_assets_test.dart     # card art
flutter test tool/export_marketing_test.dart  # publicity pieces
```

## Content

The scripts that build what is in `assets/` are in `tools/`; see
[Data sources](../../docs/engineering/DATA_SOURCES.md).
