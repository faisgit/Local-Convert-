# 🔄 Local Convert

A privacy-focused, cross-platform Flutter application built to perform high-performance file format conversions and compression **entirely locally on-device**. Local Convert ensures that your documents, images, and audio/video files never leave your device, guaranteeing absolute security and offline compatibility.

---

## ✨ Features

### 📄 Document Utilities
*   **PDF to JPG Converter**: Convert multipage PDF documents into high-quality JPEG images locally.
    *   Interactive page rendering using high-resolution layout capture.
    *   Option to download/save individual page images or package all converted pages into a `.zip` archive.
*   **Files to ZIP Compiler**: Select any set of files (documents, media, or archives) and pack them into a compressed `.zip` archive.
*   **PDF Merger**: High-performance local merging of multiple PDF files into a single document via page template drawing.
*   *Under Development*: Text to PDF converter, PDF splitter.

### 🖼️ Image Utilities *(UI Configured)*
*   *Planned/In Development*: PNG to JPG formatting, Image compression, Crop Studio (aspect ratio adjustments), and Image resizing.

### 🎵 Audio & 🎥 Video Utilities *(UI Configured)*
*   *Planned/In Development*: Audio format converters (e.g. MP3 to WAV), Audio trimming, Video conversion (e.g. MP4 to MKV), Audio extraction, and Video compression.

### 📜 Conversion History
*   Automatic logging of all successfully completed operations.
*   Logs item metadata including **File Name**, **File Type**, **Save Location**, **Timestamp**, **Action Taken**, and **File Size**.
*   Interactive history management allows searching, filtering, and clearing history logs.

### 🌓 Premium Themes & Settings
*   Equipped with a sleek, minimalist pastel design system.
*   Includes a fully tailored Light Mode and a gorgeous, premium dark mode with local persistence.

---

## 🛠️ Technology Stack & Dependencies

The project relies on a modern, robust, and clean library stack:

| Category | Package | Purpose |
| :--- | :--- | :--- |
| **State Management** | `provider` | Decoupled state and business logic management |
| **Routing** | `go_router` | Declarative, URL-aware navigation routing |
| **Database** | `hive` & `hive_flutter` | Lightweight, ultra-fast local key-value store for history & settings |
| **PDF Rendering** | `pdfx` | Multipage local PDF rendering and page image generation |
| **PDF Creation** | `syncfusion_flutter_pdf` & `pdf` | High-quality local PDF building, template drawing, and merging |
| **Utilities** | `archive` | Native Dart archive compression and extraction |
| **File Handling** | `file_picker` | Interactive native file picking and selection |

---

## 📁 Architecture & File Layout

Local Convert follows a structured, modular design pattern to separate concerns:

```mermaid
graph TD
    A[main.dart] --> B[AppRouter]
    A --> C[DatabaseService]
    B --> D[NavigationHolder]
    D --> E[HomeScreen]
    D --> F[HistoryScreen]
    E --> G[ZipConverterScreen]
    E --> H[PdfToJpgScreen]
    G --> I[ZipService]
    H --> J[PdfService]
    J --> K[pdf.dart]
```

### Main Directories
*   **[`lib/core/`](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/core/)**: Base services, routing, and configurations.
    *   **[`routes/`](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/core/routes/)**: Declares [AppRouter](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/core/routes/app_router.dart) and route path definitions.
    *   **[`services/`](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/core/services/)**: Encapsulates file operations, local database queries, and pdf/zip helper APIs.
        *   [PdfService](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/core/services/pdf_service.dart) & [pdf.dart](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/core/services/pdf/pdf.dart): Handles image-to-pdf, pdf-to-jpg rendering, and pdf merging.
        *   [ZipService](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/core/services/zip_service.dart): Implements the file-to-zip compression encoder.
        *   [DatabaseService](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/core/services/database_service.dart): Drives local storage capabilities via Hive boxes.
        *   [FileSaver](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/core/services/file_saver/): Facilitates cross-platform file downloads and native storage management.
    *   **[`themes/`](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/core/themes/)**: Declarative color schemes for [AppTheme](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/core/themes/theme.dart) (including premium dark theme).
*   **[`lib/models/`](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/models/)**: Contains [HistoryItem](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/models/history_item.dart) model with generated type adapters.
*   **[`lib/provider/`](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/provider/)**: Houses state providers like `HistoryProvider` and `SettingsProvider`.
*   **[`lib/presentation/`](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/presentation/)**: Presentation screens and reusable UI widgets.
    *   [HomeScreen](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/presentation/home/home_screen.dart): Lists available conversion categories (Document, Image, Audio, Video) and acts as the entry page.
    *   [HistoryScreen](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/presentation/history/history_screen.dart): Displays details of past local conversions.
    *   [PdfToJpgScreen](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/presentation/pdf_to_jpg/pdf_to_jpg_screen.dart): Interactive panel for selecting and rendering PDF pages.
    *   [ZipConverterScreen](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/presentation/zip_converter/zip_converter_screen.dart): Interface for custom file compression.

---

## 🚀 Running Locally

### 1. Prerequisites
Ensure you have the latest **Flutter SDK** installed and configured on your machine. You can verify this by running:
```bash
flutter doctor
```

### 2. Install Dependencies
Download the package dependencies declared in `pubspec.yaml`:
```bash
flutter pub get
```

### 3. Run Code Generator
The project uses `hive_generator` to generate database adapter code. Build the generated files using:
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Run the Project
To launch the application on an emulator, simulator, or connected device:
```bash
flutter run
```
