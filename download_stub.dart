import 'dart:typed_data';

/// Used on Android / iOS. Never called there (web only).
void downloadPdfBytes(Uint8List bytes, String fileName) {
  throw UnsupportedError('Direct download is only available on web.');
}
