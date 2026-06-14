import 'package:flutter/material.dart';

class ThemeProvider with ChangeNotifier {
  // Current application theme state backing field
  ThemeMode _themeMode = ThemeMode.light;

  // Exposes the current theme mode configuration
  ThemeMode get themeMode => _themeMode;

  // Helper getter to easily verify if dark mode is active
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  // Switches theme mode dynamically and dispatches state updates to listeners
  void toggleTheme(bool isOn) {
    _themeMode = isOn ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }
}