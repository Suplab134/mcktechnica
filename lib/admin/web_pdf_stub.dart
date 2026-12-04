import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'web_pdf_helper.dart';

Future<PickedPdfResult?> pickPdfFileImpl() async => null;

void openPdfUrlImpl(String url) {}

void downloadPdfUrlImpl(String url, String fileName) {}

Widget buildEmbeddedPdfViewerImpl({
  required String viewId,
  required String url,
  double height = 760,
}) {
  return Container(
    height: height,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: const Color(0xFFF8FAFC),
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: const Color(0xFFE2E8F0)),
    ),
    child: const Text(
      'Embedded PDF viewer is available on Web browsers.',
      style: TextStyle(
        fontFamily: AppTheme.fontFamily,
        fontSize: 13,
        color: Color(0xFF64748B),
      ),
    ),
  );
}
