import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppThemeController with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  AppThemeController() {
    _loadTheme();
  }

  void toggleTheme(bool isDark) {
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    _saveTheme();
    notifyListeners();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool('isDarkTheme') ?? false;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  Future<void> _saveTheme() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkTheme', _themeMode == ThemeMode.dark);
  }

  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: const Color(0xFFE8F5E9), // light green background
    primaryColor: const Color(0xFF66BB6A), // medium green
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF81C784), // lighter green
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    cardColor: Colors.white,
    iconTheme: const IconThemeData(color: Color(0xFF388E3C)),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Color(0xFF1B5E20)),
      bodyMedium: TextStyle(color: Color(0xFF2E7D32)),
      titleMedium: TextStyle(color: Color(0xFF1B5E20)),
      titleSmall: TextStyle(
        color: Color(0xFF1B5E20),
        fontWeight: FontWeight.bold,
      ),
      labelMedium: TextStyle(color: Color(0xFF2E7D32), fontSize: 12),
    ),
    dividerColor: const Color(0xFFBDBDBD),
    colorScheme: const ColorScheme.light(
      outline: Color(0xFFE0E0E0),
      outlineVariant: Color(0xFFBDBDBD),
      surface: Color(0xFFF5F5F5), // For search field background
      onSurface: Color(0xFF1B5E20), // For search field text
      secondary: Color(0xFF81C784), // For category containers
    ),
    // Search field theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFFF5F5F5),
      hintStyle: const TextStyle(color: Color(0xFF757575)),
      prefixIconColor: const Color(0xFF388E3C),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(color: Color(0xFF66BB6A), width: 2),
      ),
    ),
    // List tile theme
    listTileTheme: const ListTileThemeData(
      iconColor: Color(0xFF388E3C),
      textColor: Color(0xFF1B5E20),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: MaterialStatePropertyAll(Color(0xFF2E7D32)),
      trackColor: MaterialStatePropertyAll(Color(0xFF66BB6A)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF66BB6A),
        foregroundColor: Colors.white,
      ),
    ),
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF1B1F1C), // dark greenish-black
    primaryColor: const Color(0xFF2E7D32), // dark green
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF1B5E20), // darker green
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    cardColor: const Color.fromARGB(255, 56, 61, 56),
    iconTheme: const IconThemeData(color: Color(0xFF81C784)),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: Colors.white),
      bodyMedium: TextStyle(color: Color(0xFFBDBDBD)),
      titleMedium: TextStyle(color: Colors.white),
      titleSmall: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      labelMedium: TextStyle(color: Color(0xFFBDBDBD), fontSize: 12),
    ),
    dividerColor: const Color(0xFF4F4F4F),
    colorScheme: const ColorScheme.dark(
      outline: Color(0xFF4F4F4F),
      outlineVariant: Color(0xFF666666),
      surface: Color(0xFF2A2D2A), // For search field background
      onSurface: Colors.white, // For search field text
      secondary: Color(0xFF388E3C), // For category containers
    ),
    // Search field theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF2A2D2A),
      hintStyle: const TextStyle(color: Color(0xFF757575)),
      prefixIconColor: const Color(0xFF81C784),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.0),
        borderSide: const BorderSide(color: Color(0xFF81C784), width: 2),
      ),
    ),
    // List tile theme
    listTileTheme: const ListTileThemeData(
      iconColor: Color(0xFF81C784),
      textColor: Colors.white,
    ),
    switchTheme: SwitchThemeData(
      thumbColor: MaterialStatePropertyAll(Color(0xFF81C784)),
      trackColor: MaterialStatePropertyAll(Color(0xFF388E3C)),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF388E3C),
        foregroundColor: Colors.white,
      ),
    ),
  );
}
