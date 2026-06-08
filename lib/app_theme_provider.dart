// lib/app_theme_provider.dart

import 'package:flutter/material.dart';

class AppThemeProvider extends ChangeNotifier {
  bool _isDarkMode = true; 
  bool _isBurmese = true;  

  bool get isDarkMode => _isDarkMode;
  bool get isBurmese => _isBurmese;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  void toggleLanguage() {
    _isBurmese = !_isBurmese;
    notifyListeners();
  }

  String translate(String en, String my) => _isBurmese ? my : en;
}

