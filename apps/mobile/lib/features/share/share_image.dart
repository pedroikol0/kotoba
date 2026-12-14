import 'share_native.dart'
    if (dart.library.js_interop) 'share_web.dart'
    as impl;
import 'dart:typed_data';

/// Hands [png] to the share sheet of the device, with [text] to go with it.
/// False when this platform can neither share nor save it.
Future<bool> shareImage(Uint8List png, String fileName, String text) =>
    impl.shareImage(png, fileName, text);
