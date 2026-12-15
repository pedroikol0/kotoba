# Kippu (mobile app)

Flutter app. Offline-first: all content ships with the app and progress is stored on the device.

```bash
flutter pub get
flutter gen-l10n
flutter analyze
flutter test                                  # includes layout at many sizes, ~6 min
flutter run

flutter test tool/export_brand_test.dart      # icons, splash, favicon, logos, dots
flutter test tool/export_assets_test.dart     # card art
flutter test tool/export_marketing_test.dart  # publicity pieces
```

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
still work.
