import 'package:flutter/material.dart';
import 'package:local_convert/core/routes/app_router.dart';
import 'package:local_convert/core/themes/theme.dart';
import 'package:local_convert/provider/settings_provider.dart';
import 'package:provider/provider.dart';

class App extends StatelessWidget {
  const App({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final settingProvider = Provider.of<SettingsProvider>(context);
    return MaterialApp.router(
      title: 'Local Converter',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: settingProvider.isDarkMode? ThemeMode.dark : ThemeMode.light,
      routerConfig: AppRouter.router,
    );
  }
}