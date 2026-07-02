import 'package:local_convert/core/services/database_service.dart';
import 'package:flutter/material.dart';

class SettingsProvider extends ChangeNotifier{
  bool _isDarkMode = DatabaseService.isDarkMode();

  bool get isDarkMode => _isDarkMode;

  
  void toogleTheme(bool value) async {
    _isDarkMode = value;
    notifyListeners();
    DatabaseService.setDarkMode(_isDarkMode);
  }
}