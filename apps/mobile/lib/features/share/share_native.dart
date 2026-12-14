import 'package:flutter/services.dart';

/// Answered by MainActivity.kt; only Android has it for now.
const _channel = MethodChannel('kippu/share');

Future<bool> shareImage(Uint8List png, String fileName, String text) async {
  try {
    await _channel.invokeMethod('image', {
      'bytes': png,
      'name': fileName,
      'text': text,
    });
    return true;
  } on MissingPluginException {
    return false;
  } on PlatformException {
    return false;
  }
}
