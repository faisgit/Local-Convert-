import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:file_picker/file_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

/// IO-specific file saver implementation.
Future<String?> saveFileImpl(List<int> bytes, String fileName) async {
  try {
    if (Platform.isAndroid || Platform.isIOS) {
      // Mobile platforms don't always support standard save dialogs.
      // We save to a temporary folder and trigger Share Sheets (where "Save to Files" is available).
      final directory = await getTemporaryDirectory();
      final filePath = '${directory.path}/$fileName';
      final file = File(filePath);
      await file.writeAsBytes(bytes);

      await Share.shareXFiles([XFile(filePath)], subject: fileName);
      return filePath;
    }

    // Desktop platforms (Windows, macOS, Linux) support saveFile dialog.
    String? outputPath = await FilePicker.platform.saveFile(
      dialogTitle: 'Save ZIP File',
      fileName: fileName,
      type: FileType.custom,
      allowedExtensions: ['zip'],
    );

    if (outputPath != null) {
      final file = File(outputPath);
      await file.writeAsBytes(bytes);
      return outputPath;
    }
  } catch (e) {
    // Fallback: save to temp and share if possible.
    try {
      final directory = await getTemporaryDirectory();
      final filePath = '${directory.path}/$fileName';
      final file = File(filePath);
      await file.writeAsBytes(bytes);
      await Share.shareXFiles([XFile(filePath)], subject: fileName);
      return filePath;
    } catch (innerError) {
      debugPrint('Error saving/sharing file: $innerError');
    }
  }
  return null;
}
