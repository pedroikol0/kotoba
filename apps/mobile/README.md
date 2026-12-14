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

The Android application id is still `com.example.mobile`, so that installed
copies keep their progress. It has to change before publishing to a store.
