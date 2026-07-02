import 'dart:io';
import 'package:archive/archive_io.dart';
import 'package:path/path.dart' as path;
import 'package:path_provider/path_provider.dart';

class ZipService {
  /// Packages a List of Files into a single ZIP file in the temporary directory.
  static Future<File> convertToZip(List<File> files, String zipFileName) async {
    // 1. Get temporary directory
    final tempDir = await getTemporaryDirectory();

    // Ensure it ends with .zip
    String name = zipFileName.trim();
    if (name.isEmpty) {
      name = 'archive.zip';
    }
    if (!name.toLowerCase().endsWith('.zip')) {
      name = '$name.zip';
    }

    final zipPath = path.join(tempDir.path, name);
    final zipFile = File(zipPath);

    // Delete existing ZIP if any
    if (await zipFile.exists()) {
      await zipFile.delete();
    }

    // 2. Add files using ZipFileEncoder
    final encoder = ZipFileEncoder();
    encoder.create(zipFile.path);

    for (final file in files) {
      if (await file.exists()) {
        await encoder.addFile(file);
      }
    }

    encoder.close();
    return zipFile;
  }
}
