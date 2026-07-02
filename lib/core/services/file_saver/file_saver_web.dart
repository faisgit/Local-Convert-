import 'dart:html' as html;
import 'package:flutter/foundation.dart';

/// Web-specific file saver implementation.
Future<String?> saveFileImpl(List<int> bytes, String fileName) async {
  try {
    final blob = html.Blob([bytes]);
    final url = html.Url.createObjectUrlFromBlob(blob);
    html.AnchorElement(href: url)
      ..setAttribute("download", fileName)
      ..click();
    html.Url.revokeObjectUrl(url);
    return 'downloaded';
  } catch (e) {
    debugPrint('Web save file error: $e');
    return null;
  }
}
