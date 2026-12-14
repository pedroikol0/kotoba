import 'dart:js_interop';
import 'dart:typed_data';

extension type _FileOptions._(JSObject _) implements JSObject {
  external factory _FileOptions({String type});
}

@JS('File')
extension type _File._(JSObject _) implements JSObject {
  external _File(JSArray<JSAny> bits, String name, _FileOptions options);
}

extension type _ShareData._(JSObject _) implements JSObject {
  external factory _ShareData({JSArray<_File> files, String text});
}

@JS('navigator')
external _Navigator get _navigator;

extension type _Navigator._(JSObject _) implements JSObject {
  external bool canShare(_ShareData data);
  external JSPromise<JSAny?> share(_ShareData data);
}

@JS('URL.createObjectURL')
external String _createUrl(JSObject blob);

@JS('document.createElement')
external _Anchor _create(String tag);

extension type _Anchor._(JSObject _) implements JSObject {
  external set href(String v);
  external set download(String v);
  external void click();
}

/// The share sheet where the browser has one; otherwise the image is
/// downloaded, to be posted by hand.
Future<bool> shareImage(Uint8List png, String fileName, String text) async {
  final file = _File(
    [png.toJS].toJS,
    fileName,
    _FileOptions(type: 'image/png'),
  );
  final data = _ShareData(files: [file].toJS, text: text);
  try {
    if (_navigator.canShare(data)) {
      await _navigator.share(data).toDart;
      return true;
    }
  } catch (e) {
    // Closing the sheet is a choice, not a failure.
    if ('$e'.contains('AbortError')) return true;
  }
  _create('a')
    ..href = _createUrl(file)
    ..download = fileName
    ..click();
  return true;
}
