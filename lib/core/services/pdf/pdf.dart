import 'dart:io';
import 'dart:ui';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart' hide PdfDocument, PdfPage;
import 'package:pdf/widgets.dart' as pw;
import 'package:syncfusion_flutter_pdf/pdf.dart';

Future<File> convertImagesToPdf(List<File> imageFiles) async {
  // Initialize the PDF document instance
  final pdf = pw.Document();

  for (final file in imageFiles) {
    // Read the image file as bytes
    final imageBytes = await file.readAsBytes();
    
    // Create a PDF-compatible memory image
    final pdfImage = pw.MemoryImage(imageBytes);

    // Add a single page for each image
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4, // Define the page structure
        build: (pw.Context context) {
          return pw.Center(
            child: pw.Image(pdfImage, fit: pw.BoxFit.contain),
          );
        },
      ),
    );
  }

  // Get the safe directory to store the file
  final outputDir = await getApplicationDocumentsDirectory();
  final pdfFile = File("${outputDir.path}/converted_images.pdf");

  // Save the bytes directly into the file
  await pdfFile.writeAsBytes(await pdf.save());
  return pdfFile;
}





Future<File> mergePdfFiles(List<String> pdfPaths) async {
  // 1. Create a new PDF document
  final PdfDocument newDocument = PdfDocument();

  for (final String path in pdfPaths) {
    final File file = File(path);
    final List<int> bytes = await file.readAsBytes();

    // 2. Load the existing document
    final PdfDocument loadedDocument = PdfDocument(inputBytes: bytes);

    // 3. Loop through pages and draw them onto the new document
    for (int i = 0; i < loadedDocument.pages.count; i++) {
      final PdfPage page = newDocument.pages.add();
      final PdfTemplate template = loadedDocument.pages[i].createTemplate();
      page.graphics.drawPdfTemplate(template, Offset.zero);
    }
    
    // Dispose the loaded document
    loadedDocument.dispose();
  }

  // 4. Save the resulting merged bytes
  final List<int> mergedBytes = await newDocument.save();
  newDocument.dispose();

  // 5. Save the resulting merged bytes to a new local file
  final Directory outputDir = await getApplicationDocumentsDirectory();
  final File outputFile = File('${outputDir.path}/merged_output.pdf');
  await outputFile.writeAsBytes(mergedBytes, flush: true);

  return outputFile;
}

