import 'file_saver_stub.dart'
    if (dart.library.io) 'file_saver_io.dart'
    if (dart.library.html) 'file_saver_web.dart';

abstract class FileSaver {
  /// Saves/downloads bytes with the given fileName.
  /// Returns the saved file path/destination, or null if canceled/failed.
  static Future<String?> saveFile(List<int> bytes, String fileName) =>
      saveFileImpl(bytes, fileName);
}
