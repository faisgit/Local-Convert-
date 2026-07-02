import 'package:flutter/material.dart';
import 'package:local_convert/app.dart';
import 'package:local_convert/core/services/database_service.dart';
import 'package:local_convert/provider/history_provider.dart';
import 'package:local_convert/provider/settings_provider.dart';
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
    )
  );
}

