import 'package:flutter/material.dart';
import 'package:convertix/app.dart';
import 'package:convertix/core/services/database_service.dart';
import 'package:convertix/provider/history_provider.dart';
import 'package:convertix/provider/settings_provider.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseService.init();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsProvider()),
        ChangeNotifierProvider(create: (_) => HistoryProvider()),
      ],
      child: const App(),
    ),
  );
}
