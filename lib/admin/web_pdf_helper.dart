import 'package:flutter/material.dart';

import 'web_pdf_stub.dart'
    if (dart.library.js_interop) 'web_pdf_web.dart' as impl;

class PickedPdfResult {
  const PickedPdfResult({
    required this.fileName,
    required this.blobUrl,
    required this.sizeBytes,
  });

  final String fileName;
  final String blobUrl;
  final int sizeBytes;

  String get sizeLabel {
    if (sizeBytes < 1024) return '$sizeBytes B';
    final kb = sizeBytes / 1024;
    if (kb < 1024) return '${kb.toStringAsFixed(1)} KB';
    final mb = kb / 1024;
    return '${mb.toStringAsFixed(2)} MB';
  }
}

Future<PickedPdfResult?> pickPdfFile() => impl.pickPdfFileImpl();

void openPdfUrl(String url) => impl.openPdfUrlImpl(url);

void downloadPdfUrl(String url, String fileName) =>
    impl.downloadPdfUrlImpl(url, fileName);

Widget buildEmbeddedPdfViewer({
  required String viewId,
  required String url,
  double height = 760,
}) =>
    impl.buildEmbeddedPdfViewerImpl(viewId: viewId, url: url, height: height);
