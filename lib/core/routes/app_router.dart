import 'package:convertix/presentation/home/navigation_holder.dart';
import 'package:go_router/go_router.dart';
import 'package:convertix/core/routes/route_name.dart';
import 'package:convertix/core/routes/route_path.dart';
import 'package:convertix/presentation/history/history_screen.dart';
import 'package:convertix/presentation/home/home_screen.dart';
import 'package:convertix/presentation/home/navigation_holder.dart';
import 'package:convertix/presentation/zip_converter/zip_converter_screen.dart';
import 'package:convertix/presentation/pdf_to_jpg/pdf_to_jpg_screen.dart';
import 'package:convertix/presentation/images_to_pdf/images_to_pdf_screen.dart';
import 'package:convertix/presentation/settings/settings_screen.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router  = GoRouter(
    debugLogDiagnostics: true,
    initialLocation: RoutePath.splash,
    routes: [
      GoRoute(
        name: RouteName.splash,
        path: RoutePath.splash, 
        builder: (context, state) =>  const NavigationHolder()
      ),
      GoRoute(
        name: RouteName.home,
        path: RoutePath.home, 
        builder: (context, state) =>   const HomeScreen()
      ),
      GoRoute(
        name: RouteName.history,
        path: RoutePath.history, 
        builder: (context, state) =>  const HistoryScreen()
      ),
      GoRoute(
        name: RouteName.zipConverter,
        path: RoutePath.zipConverter, 
        builder: (context, state) => const ZipConverterScreen()
      ),
      GoRoute(
        name: RouteName.pdfToJpg,
        path: RoutePath.pdfToJpg, 
        builder: (context, state) => const PdfToJpgScreen()
      ),
      GoRoute(
        name: RouteName.imagesToPdf,
        path: RoutePath.imagesToPdf,
        builder: (context, state) => const ImagesToPdfScreen()
      ),
      GoRoute(
        name: RouteName.settings,
        path: RoutePath.settings, 
        builder: (context, state) => const SettingsScreen()
      ),
    ]
  );

}