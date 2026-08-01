# 🔄 Convertix

Convertix is a premium, privacy-first, cross-platform utility application built with Flutter. It enables high-performance file conversions, merging, and compression **entirely locally on-device**. By processing all files locally, Convertix guarantees absolute data privacy, zero server dependency, and complete offline functionality.

---

## ✨ Key Features

### 📄 Document Suite
*   **PDF to JPG Converter**: Convert multipage PDF documents into high-quality JPEG images locally.
    *   Interactive page rendering with high-resolution layout preview.
    *   Save individual page images or package all converted pages into a `.zip` archive.
*   **Files to ZIP Compiler**: Select any set of files (documents, images, or media) and pack them into a compressed `.zip` archive.
*   **PDF Merger**: Merge multiple PDF files into a single document using high-performance local page drawing.

### 🖼️ Image Suite (In Progress)
*   PNG to JPG conversion, local image compression, crop studio, and interactive resizing.

### 🎵 Audio & Video Suite (In Progress)
*   Audio format conversion (e.g., MP3 to WAV), audio trimming, video conversion (e.g., MP4 to MKV), and audio extraction.

### 📜 Local Conversion History
*   Fully offline log of all completed conversion tasks.
*   Keeps track of file name, file type, save path, file size, operation timestamp, and action taken.
*   Built-in search and filter capability to quickly locate past actions.

---

## 🛠️ Technology Stack & Dependencies

Convertix is powered by a modern, robust, and clean Flutter package stack:

| Category | Library | Purpose |
| :--- | :--- | :--- |
| **State Management** | `provider` | Decoupled state propagation and business logic |
| **Routing** | `go_router` | Declarative, URL-aware navigation routing |
| **Local Database** | `hive` & `hive_flutter` | Lightweight, ultra-fast local key-value store for configuration and logs |
| **PDF Rendering** | `pdfx` | Multipage local PDF rendering and page image generation |
| **PDF Creation** | `syncfusion_flutter_pdf` & `pdf` | High-quality local PDF building and merging |
| **Compression** | `archive` | Native Dart archive compression and extraction |
| **File Handling** | `file_picker` | Interactive native file picking and selection |

---

## 📁 Architecture & File Structure

Convertix follows a modular design pattern to cleanly separate core services from the presentation layer:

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
*   **[`lib/core/`](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/core/)**: Base services, routing, themes, and configurations.
    *   **[`routes/`](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/core/routes/)**: Declares `AppRouter` and route path definitions.
    *   **[`services/`](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/core/services/)**: Encapsulates file operations, local database queries, and pdf/zip helper APIs.
*   **[`lib/models/`](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/models/)**: Contains data models (e.g. `HistoryItem`) and database adapters.
*   **[`lib/provider/`](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/provider/)**: Houses state providers like `HistoryProvider` and `SettingsProvider`.
*   **[`lib/presentation/`](file:///c:/Users/Faisal%20Ansari/Desktop/local_convert/lib/presentation/)**: Presentation screens and reusable UI widgets.

---

## 🚀 Running Locally

### 1. Prerequisites
Ensure you have the Flutter SDK installed on your system. Verify your installation by running:
```bash
flutter doctor
```

### 2. Install Dependencies
Download the package dependencies declared in `pubspec.yaml`:
```bash
flutter pub get
```

### 3. Run Code Generator
The project uses `hive_generator` for database adapter generation. Run the build runner command:
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 4. Run the Project
Launch the application on an emulator, simulator, or connected device:
```bash
flutter run
```

