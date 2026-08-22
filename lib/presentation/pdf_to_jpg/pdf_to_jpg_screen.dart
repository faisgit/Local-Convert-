import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:convertix/core/services/file_services.dart';
import 'package:convertix/core/services/pdf_service.dart';
import 'package:convertix/core/services/zip_service.dart';
import 'package:convertix/core/services/file_saver/file_saver.dart';
import 'package:convertix/provider/history_provider.dart';
import 'package:convertix/presentation/widgets/bouncy_button.dart';

class PdfToJpgScreen extends StatefulWidget {
  const PdfToJpgScreen({super.key});

  @override
  State<PdfToJpgScreen> createState() => _PdfToJpgScreenState();
}

class _PdfToJpgScreenState extends State<PdfToJpgScreen> {
  File? _selectedPdf;
  bool _isConverting = false;
  List<File> _convertedJpgFiles = [];
  bool _isZippingAndSaving = false;
  String? _savedPath;
  String? _errorMessage;

  // Format Bytes
  String _formatBytes(int bytes, {int decimals = 1}) {
    if (bytes <= 0) return "0 B";
    const suffixes = ["B", "KB", "MB", "GB", "TB"];
    var i = (log(bytes) / log(1024)).floor();
    return '${(bytes / pow(1024, i)).toStringAsFixed(decimals)} ${suffixes[i]}';
  }

  Future<void> _pickPdf() async {
    setState(() {
      _errorMessage = null;
      _convertedJpgFiles.clear();
      _savedPath = null;
      _selectedPdf = null;
    });

    try {
      final result = await FileServices.pickFile(
        isAllowMultipleFiles: false,
        allowedExtensions: ['pdf'],
      );

      if (result != null && result.files.isNotEmpty && result.files.first.path != null) {
        setState(() {
          _selectedPdf = File(result.files.first.path!);
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Failed to select PDF: $e';
      });
    }
  }

  Future<void> _convertPdf() async {
    if (_selectedPdf == null) return;

    setState(() {
      _isConverting = true;
      _errorMessage = null;
      _convertedJpgFiles.clear();
      _savedPath = null;
    });

    try {
      final jpgFiles = await PdfService.convertPdfToJpg(_selectedPdf!.path);

      setState(() {
        _convertedJpgFiles = jpgFiles;
        _isConverting = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Successfully rendered ${jpgFiles.length} pages to JPG!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isConverting = false;
        _errorMessage = 'Failed to convert PDF: $e';
      });
    }
  }

  Future<void> _downloadZip() async {
    if (_convertedJpgFiles.isEmpty) return;

    setState(() {
      _isZippingAndSaving = true;
      _errorMessage = null;
    });

    try {
      final pdfName = _selectedPdf!.path.split('/').last.split('\\').last;
      final baseName = pdfName.toLowerCase().endsWith('.pdf')
          ? pdfName.substring(0, pdfName.length - 4)
          : pdfName;
      final zipFileName = '${baseName}_images.zip';

      // 1. Convert List<File> into a single ZIP file
      final zipFile = await ZipService.convertToZip(_convertedJpgFiles, zipFileName);

      // 2. Download/save the ZIP file
      final bytes = await zipFile.readAsBytes();
      final savedLocation = await FileSaver.saveFile(bytes, zipFileName);

      if (savedLocation != null) {
        setState(() {
          _savedPath = savedLocation;
          _isZippingAndSaving = false;
        });

        // 3. Log to History
        if (mounted) {
          final fileSize = await zipFile.length();
          if (!mounted) return;

          await context.read<HistoryProvider>().addHistory({
            'fileName': zipFileName,
            'fileType': 'zip',
            'filePath': savedLocation,
            'timestamp': DateTime.now(),
            'operation': 'PDF to JPG (ZIP)',
            'fileSize': fileSize,
          });

          if (!mounted) return;

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('ZIP downloaded/saved to: $savedLocation'),
              backgroundColor: Colors.blueAccent,
              duration: const Duration(seconds: 4),
            ),
          );
        }
      } else {
        setState(() {
          _isZippingAndSaving = false;
        });
      }
    } catch (e) {
      setState(() {
        _isZippingAndSaving = false;
        _errorMessage = 'Failed to create and save ZIP archive: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    final scaffoldBg = isDark ? const Color(0xFF0F111A) : const Color(0xFFF9F9FB);
    final cardBg = isDark ? const Color(0xFF161925) : Colors.white;
    final primaryColor = theme.colorScheme.primary;

    final pdfName = _selectedPdf?.path.split('/').last.split('\\').last;
    int pdfSize = 0;
    if (_selectedPdf != null) {
      try {
        pdfSize = _selectedPdf!.lengthSync();
      } catch (_) {}
    }

    return Scaffold(
      backgroundColor: scaffoldBg,
      appBar: AppBar(
        title: Text(
          'PDF to JPG Converter',
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_ios_new,
            size: 20,
            color: isDark ? Colors.white : Colors.black87,
          ),
          onPressed: () => context.pop(),
        ),
        elevation: 0,
        backgroundColor: Colors.transparent,
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Description
              Text(
                'Convert pages of a PDF document into high-quality JPEG images, package them automatically, and download as a ZIP file.',
                style: TextStyle(
                  fontSize: 14,
                  color: isDark ? Colors.white70 : Colors.black54,
                ),
              ),
              const SizedBox(height: 24),

              // Error display
              if (_errorMessage != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.1),
                    border: Border.all(color: Colors.red.withOpacity(0.3)),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline, color: Colors.red),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          _errorMessage!,
                          style: const TextStyle(color: Colors.red, fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],

              // Upload Container
              if (_selectedPdf == null) ...[
                BouncyButton(
                  onTap: _pickPdf,
                  child: Container(
                    height: 180,
                    decoration: BoxDecoration(
                      color: isDark ? cardBg : Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: primaryColor.withOpacity(0.4),
                        style: BorderStyle.solid,
                        width: 1.5,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.red.withOpacity(0.12),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.picture_as_pdf,
                            color: Colors.red,
                            size: 36,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'Upload PDF Document',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Tap to select a PDF file from your device',
                          style: TextStyle(
                            fontSize: 12,
                            color: isDark ? Colors.white60 : Colors.black45,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ] else ...[
                // Selected File Card
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardBg,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.12),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Icon(
                              Icons.picture_as_pdf,
                              color: Colors.red,
                              size: 28,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  pdfName ?? '',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  _formatBytes(pdfSize),
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: isDark ? Colors.white60 : Colors.black54,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          if (!_isConverting && _convertedJpgFiles.isEmpty)
                            IconButton(
                              icon: const Icon(Icons.refresh, color: Colors.blueAccent),
                              tooltip: 'Change PDF',
                              onPressed: _pickPdf,
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],

              // Convert Trigger Button
              if (_selectedPdf != null && !_isConverting && _convertedJpgFiles.isEmpty) ...[
                BouncyButton(
                  onTap: _convertPdf,
                  child: Container(
                    height: 54,
                    decoration: BoxDecoration(
                      color: primaryColor,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: primaryColor.withOpacity(0.3),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.transform, color: Colors.white),
                        SizedBox(width: 8),
                        Text(
                          'Convert PDF to JPG',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],

              // Converting State Loader
              if (_isConverting) ...[
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircularProgressIndicator(strokeWidth: 3),
                      const SizedBox(height: 20),
                      Text(
                        'Converting PDF pages to JPG...',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: isDark ? Colors.white70 : Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'This might take a moment for larger documents.',
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark ? Colors.white54 : Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              // Conversion Complete & Zipped Download Section
              if (_convertedJpgFiles.isNotEmpty) ...[
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.green.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.green.withOpacity(0.25),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: const BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.done_all,
                              color: Colors.white,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Conversion Successful!',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Colors.green,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Generated Pages: ${_convertedJpgFiles.length} JPG images',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: isDark ? Colors.white70 : Colors.black87,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      const Divider(height: 1),
                      const SizedBox(height: 20),

                      // Download ZIPPED link/button
                      BouncyButton(
                        onTap: _isZippingAndSaving ? () {} : _downloadZip,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: primaryColor,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: _isZippingAndSaving
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.folder_zip_outlined, color: Colors.white),
                                    SizedBox(width: 8),
                                    Text(
                                      'Download ZIP File',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                      const SizedBox(height: 12),

                      if (_savedPath != null) ...[
                        Text(
                          'Saved at: $_savedPath',
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.blueGrey,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                      ],

                      OutlinedButton(
                        onPressed: () {
                          setState(() {
                            _selectedPdf = null;
                            _convertedJpgFiles.clear();
                            _savedPath = null;
                          });
                        },
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          side: BorderSide(color: primaryColor),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          'Convert Another PDF',
                          style: TextStyle(
                            color: primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
