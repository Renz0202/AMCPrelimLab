import 'package:flutter/material.dart';

enum AppThemeStyle {
  classic,
  ocean,
  sunset,
  forest,
  purple,
}

class AppThemes {
  // Classic Themes
  static final ThemeData classicLight = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.blue,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.blue,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue).copyWith(
      secondary: Colors.amber,
      brightness: Brightness.light,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.black),
      bodyMedium: TextStyle(color: Colors.black87),
    ),
  );

  static final ThemeData classicDark = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.blue,
    scaffoldBackgroundColor: const Color(0xFF121212),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1F1F1F),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue).copyWith(
      secondary: Colors.amber,
      brightness: Brightness.dark,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Colors.white70),
    ),
  );

  // Ocean Theme
  static final ThemeData oceanLight = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.teal,
    scaffoldBackgroundColor: const Color(0xFFE0F7FA),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF00897B),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.teal).copyWith(
      secondary: const Color(0xFF26C6DA),
      brightness: Brightness.light,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF004D40)),
      bodyMedium: TextStyle(color: Color(0xFF00695C)),
    ),
  );

  static final ThemeData oceanDark = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.teal,
    scaffoldBackgroundColor: const Color(0xFF004D40),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF00251A),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.teal).copyWith(
      secondary: const Color(0xFF26C6DA),
      brightness: Brightness.dark,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFFE0F2F1)),
      bodyMedium: TextStyle(color: Color(0xFFB2DFDB)),
    ),
  );

  // Sunset Theme
  static final ThemeData sunsetLight = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.orange,
    scaffoldBackgroundColor: const Color(0xFFFFF3E0),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFFFF6F00),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.orange).copyWith(
      secondary: const Color(0xFFFF5722),
      brightness: Brightness.light,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFFE65100)),
      bodyMedium: TextStyle(color: Color(0xFFF57C00)),
    ),
  );

  static final ThemeData sunsetDark = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.orange,
    scaffoldBackgroundColor: const Color(0xFF3E2723),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1B0000),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.orange).copyWith(
      secondary: const Color(0xFFFF5722),
      brightness: Brightness.dark,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFFFFCCBC)),
      bodyMedium: TextStyle(color: Color(0xFFFFAB91)),
    ),
  );

  // Forest Theme
  static final ThemeData forestLight = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.green,
    scaffoldBackgroundColor: const Color(0xFFF1F8E9),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF558B2F),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.green).copyWith(
      secondary: const Color(0xFF8BC34A),
      brightness: Brightness.light,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF33691E)),
      bodyMedium: TextStyle(color: Color(0xFF558B2F)),
    ),
  );

  static final ThemeData forestDark = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.green,
    scaffoldBackgroundColor: const Color(0xFF1B5E20),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF0D2818),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.green).copyWith(
      secondary: const Color(0xFF8BC34A),
      brightness: Brightness.dark,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFFDCEDC8)),
      bodyMedium: TextStyle(color: Color(0xFFC5E1A5)),
    ),
  );

  // Purple Theme
  static final ThemeData purpleLight = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.purple,
    scaffoldBackgroundColor: const Color(0xFFF3E5F5),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF7B1FA2),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.purple).copyWith(
      secondary: const Color(0xFFAB47BC),
      brightness: Brightness.light,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF4A148C)),
      bodyMedium: TextStyle(color: Color(0xFF6A1B9A)),
    ),
  );

  static final ThemeData purpleDark = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.purple,
    scaffoldBackgroundColor: const Color(0xFF311B92),
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1A0033),
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.purple).copyWith(
      secondary: const Color(0xFFAB47BC),
      brightness: Brightness.dark,
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFFE1BEE7)),
      bodyMedium: TextStyle(color: Color(0xFFCE93D8)),
    ),
  );

  // Legacy names for backward compatibility
  static ThemeData get lightTheme => classicLight;
  static ThemeData get darkTheme => classicDark;

  static ThemeData getTheme(AppThemeStyle style, bool isDark) {
    switch (style) {
      case AppThemeStyle.classic:
        return isDark ? classicDark : classicLight;
      case AppThemeStyle.ocean:
        return isDark ? oceanDark : oceanLight;
      case AppThemeStyle.sunset:
        return isDark ? sunsetDark : sunsetLight;
      case AppThemeStyle.forest:
        return isDark ? forestDark : forestLight;
      case AppThemeStyle.purple:
        return isDark ? purpleDark : purpleLight;
    }
  }

  static String getThemeName(AppThemeStyle style) {
    switch (style) {
      case AppThemeStyle.classic:
        return 'Classic';
      case AppThemeStyle.ocean:
        return 'Ocean';
      case AppThemeStyle.sunset:
        return 'Sunset';
      case AppThemeStyle.forest:
        return 'Forest';
      case AppThemeStyle.purple:
        return 'Purple';
    }
  }

  static IconData getThemeIcon(AppThemeStyle style) {
    switch (style) {
      case AppThemeStyle.classic:
        return Icons.brush;
      case AppThemeStyle.ocean:
        return Icons.water;
      case AppThemeStyle.sunset:
        return Icons.wb_sunny;
      case AppThemeStyle.forest:
        return Icons.park;
      case AppThemeStyle.purple:
        return Icons.color_lens;
    }
  }

  static Color getThemeColor(AppThemeStyle style) {
    switch (style) {
      case AppThemeStyle.classic:
        return Colors.blue;
      case AppThemeStyle.ocean:
        return Colors.teal;
      case AppThemeStyle.sunset:
        return Colors.orange;
      case AppThemeStyle.forest:
        return Colors.green;
      case AppThemeStyle.purple:
        return Colors.purple;
    }
  }
}
