import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import 'download_stub.dart' if (dart.library.html) 'download_web.dart';

class ShareService {
  static String _safeName(String name) =>
      name.trim().replaceAll(RegExp(r'[^\w\u0600-\u06FF]+'), '_');

  /// Saves the PDF in the app folder (mobile).
  static Future<File> savePdf(Uint8List bytes, String name) async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/CV_${_safeName(name)}.pdf');
    return file.writeAsBytes(bytes, flush: true);
  }

  /// Mobile: save + open the system share sheet (WhatsApp, email, ...).
  /// Web: downloads the PDF through the browser.
  /// Throws on failure; the caller shows a message.
  static Future<void> sharePdf(Uint8List bytes, String name) async {
    if (kIsWeb) {
      downloadPdfBytes(bytes, 'CV_${_safeName(name)}.pdf');
      return;
    }
    final file = await savePdf(bytes, name);
    await Share.shareXFiles(
      [XFile(file.path, mimeType: 'application/pdf')],
      text: 'CV - $name',
    );
  }
}
