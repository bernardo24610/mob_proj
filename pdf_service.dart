import 'dart:typed_data';

import 'package:flutter/services.dart' show rootBundle;
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;

import '../models/cv_data.dart';

/// Builds an A4 PDF that mirrors the preview screen
/// (same order and colors as widgets/cv_header.dart).
class PdfService {
  static const _primary = PdfColor.fromInt(0xFF1F3A5F);
  static const _accent = PdfColor.fromInt(0xFFE8EEF6);
  static const _text = PdfColor.fromInt(0xFF1B1B1B);
  static const _muted = PdfColor.fromInt(0xFF6B7280);
  static const _border = PdfColor.fromInt(0xFFD5DCE6);

  static Future<Uint8List> buildCvPdf(CvData d) async {
    // Embedded font so the PDF renders the same on every device.
    final regular = pw.Font.ttf(
        await rootBundle.load('assets/fonts/Amiri-Regular.ttf'));
    final bold =
        pw.Font.ttf(await rootBundle.load('assets/fonts/Amiri-Bold.ttf'));

    final doc = pw.Document(
      title: 'CV - ${d.fullName}',
      theme: pw.ThemeData.withFont(base: regular, bold: bold),
    );

    doc.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(32),
        textDirection: pw.TextDirection.ltr,
        build: (context) => [
          _header(d),
          pw.SizedBox(height: 20),
          _section('Section', d.section),
          _section('Department', d.department),
          _section('National ID', d.nationalId),
        ],
      ),
    );

    return doc.save();
  }

  static pw.Widget _header(CvData d) {
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.symmetric(horizontal: 22, vertical: 26),
      decoration: const pw.BoxDecoration(
        color: _primary,
        borderRadius: pw.BorderRadius.all(pw.Radius.circular(14)),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(
            d.fullName,
            style: pw.TextStyle(
              color: PdfColors.white,
              fontSize: 28,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
          pw.SizedBox(height: 8),
          pw.Text(
            '${d.department} • ${d.section}',
            style: const pw.TextStyle(color: PdfColors.grey300, fontSize: 16),
          ),
        ],
      ),
    );
  }

  static pw.Widget _section(String title, String value, ) {
    return pw.Container(
      width: double.infinity,
      margin: const pw.EdgeInsets.only(bottom: 12),
      padding: const pw.EdgeInsets.all(14),
      decoration: pw.BoxDecoration(
        color: _accent,
        border: pw.Border.all(color: _border),
        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(8)),
      ),
      child: pw.Column(
        crossAxisAlignment: pw.CrossAxisAlignment.start,
        children: [
          pw.Text(title,
              style: const pw.TextStyle(color: _muted, fontSize: 13)),
          pw.SizedBox(height: 6),
          pw.Text(
            value,
            style: pw.TextStyle(
              color: _text,
              fontSize: 18,
              fontWeight: pw.FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
