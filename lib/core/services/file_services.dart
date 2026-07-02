import 'package:file_picker/file_picker.dart';

class FileServices {
  static Future<FilePickerResult?> pickFile({
    bool? isAllowMultipleFiles,
    List<String>? allowedExtensions,
    String? dialogTitle,
  }) async {
    final hasExtensions = allowedExtensions != null && allowedExtensions.isNotEmpty;
    return FilePicker.platform.pickFiles(
      type: hasExtensions ? FileType.custom : FileType.any,
      allowedExtensions: hasExtensions ? allowedExtensions : null,
      dialogTitle: dialogTitle,
      allowMultiple: isAllowMultipleFiles ?? false,
    );
  }
}