import 'package:go_router/go_router.dart';
import 'package:local_convert/core/routes/route_name.dart';
import 'package:local_convert/core/routes/route_path.dart';
import 'package:local_convert/presentation/history/history_screen.dart';
import 'package:local_convert/presentation/home/home_screen.dart';
import 'package:local_convert/presentation/home/navigation_holder.dart';
import 'package:local_convert/presentation/zip_converter/zip_converter_screen.dart';
import 'package:local_convert/presentation/pdf_to_jpg/pdf_to_jpg_screen.dart';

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
      // GoRoute(
      //   name: RouteName.settings,
      //   path: RoutePath.settings, 
      //   builder: (context, state) =>  SettingsScreen()
      // ),
    ]
  );

}