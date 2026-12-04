import 'dart:async';
import 'dart:js_interop';
import 'dart:ui_web' as ui_web;

import 'package:flutter/material.dart';
import 'package:web/web.dart' as web;

import 'web_pdf_helper.dart';

final Set<String> _registeredPdfViews = <String>{};

Future<PickedPdfResult?> pickPdfFileImpl() {
  final completer = Completer<PickedPdfResult?>();
  final input = web.HTMLInputElement()
    ..type = 'file'
    ..accept = 'application/pdf,.pdf';

  void finish(PickedPdfResult? value) {
    if (!completer.isCompleted) {
      completer.complete(value);
    }
  }

  input.onChange.listen((_) async {
    final files = input.files;
    if (files == null || files.length == 0) {
      finish(null);
      return;
    }
    final file = files.item(0);
    if (file == null) {
      finish(null);
      return;
    }
    try {
      final buffer = await file.arrayBuffer().toDart;
      final bytes = buffer.toDart.asUint8List();
      final blob = web.Blob(
        <JSAny>[bytes.toJS].toJS,
        web.BlobPropertyBag(type: 'application/pdf'),
      );
      final blobUrl = web.URL.createObjectURL(blob);
      finish(
        PickedPdfResult(
          fileName: file.name,
          blobUrl: blobUrl,
          sizeBytes: bytes.length,
        ),
      );
    } catch (_) {
      finish(null);
    }
  });

  // Handle dialog cancel cleanly across browsers
  late final StreamSubscription<web.Event> cancelSub;
  late final StreamSubscription<web.Event> focusSub;

  void cleanup() {
    cancelSub.cancel();
    focusSub.cancel();
  }

  cancelSub =
      const web.EventStreamProvider<web.Event>('cancel').forTarget(input).listen(
    (_) {
      cleanup();
      finish(null);
    },
  );

  focusSub = web.EventStreamProviders.focusEvent.forTarget(web.window).listen(
    (_) {
      Future<void>.delayed(const Duration(milliseconds: 500), () {
        cleanup();
        if (!completer.isCompleted) {
          final files = input.files;
          if (files == null || files.length == 0) {
            finish(null);
          }
        }
      });
    },
  );

  input.click();
  return completer.future;
}

void openPdfUrlImpl(String url) {
  web.window.open(url, '_blank');
}

void downloadPdfUrlImpl(String url, String fileName) {
  final anchor = web.HTMLAnchorElement()
    ..href = url
    ..download = fileName
    ..style.display = 'none';
  web.document.body?.append(anchor);
  anchor.click();
  anchor.remove();
}

Widget buildEmbeddedPdfViewerImpl({
  required String viewId,
  required String url,
  double height = 760,
}) {
  if (_registeredPdfViews.add(viewId)) {
    ui_web.platformViewRegistry.registerViewFactory(viewId, (int id) {
      final iframe = web.HTMLIFrameElement()
        ..src = '$url#toolbar=1&navpanes=0'
        ..style.border = 'none'
        ..style.width = '100%'
        ..style.height = '100%'
        ..style.backgroundColor = '#F8FAFC';
      return iframe;
    });
  }

  return ClipRRect(
    borderRadius: BorderRadius.circular(12),
    child: SizedBox(
      width: double.infinity,
      height: height,
      child: HtmlElementView(viewType: viewId),
    ),
  );
}
