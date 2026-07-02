import 'dart:io';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img_tools;
import 'package:local_convert/core/services/pdf/pdf.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdfx/pdfx.dart';



class PdfService {
  static Future<List<File>> convertPdfToJpg(String pdfPath) async {
    List<File> jpgFiles = [];
    // Open the Pdf Document
    final document = await PdfDocument.openFile(pdfPath);

    // 2. Get the application's temporary directory to save the output files
    final tempDir = await getTemporaryDirectory();

    // 3. Iterate through every page of the PDF document
    for (int i = 1; i <= document.pagesCount; i++) {
      final page = await document.getPage(i);

      // 4. Render the page to image bytes (adjust width/height for quality)
      final pageImage = await page.render(
        width: page.width * 2, // Multiplied by 2 for higher resolution/clarity
        height: page.height * 2,
        format: PdfPageImageFormat.png, // Initial raw layout capture
      );

      if (pageImage != null) {
        // 5. Decode the raw bytes into an image object using the 'image' package
        final decodedImage = img_tools.decodeImage(pageImage.bytes);

        if (decodedImage != null) {
          // 6. Encode the decoded image into JPEG format
          final jpgBytes = Uint8List.fromList(
            img_tools.encodeJpg(decodedImage, quality: 90),
          );

          // 7. Write the JPG bytes to a local file
          final jpgFile = File('${tempDir.path}/page_$i.jpg');
          await jpgFile.writeAsBytes(jpgBytes);

          jpgFiles.add(jpgFile);
        }
      }

      // Close the page instance to release memory
      await page.close();
    }

    // Close the document instance
    await document.close();

    return jpgFiles;
  }

  static Future<File> convertPhotoToPdf(List<File> images) async{
    File document = await convertImagesToPdf(images);
    return document;
  }
}
