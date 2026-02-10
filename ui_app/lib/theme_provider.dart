import 'package:flutter/material.dart';
import 'app_themes.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  AppThemeStyle _themeStyle = AppThemeStyle.classic;

  ThemeMode get themeMode => _themeMode;
  AppThemeStyle get themeStyle => _themeStyle;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  ThemeData get currentTheme => AppThemes.getTheme(_themeStyle, isDarkMode);

  void toggleTheme() {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setTheme(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  void setThemeStyle(AppThemeStyle style) {
    _themeStyle = style;
    notifyListeners();
  }

  void setThemeAndStyle(ThemeMode mode, AppThemeStyle style) {
    _themeMode = mode;
    _themeStyle = style;
    notifyListeners();
  }
}
