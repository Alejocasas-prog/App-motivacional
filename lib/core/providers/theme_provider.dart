import 'package:flutter/material.dart';
import 'package:motivatinal_app/core/services/hive_service.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'app_theme_mode';

  bool _isDarkMode = false;

  bool get isDarkMode => _isDarkMode;

  ThemeMode get themeMode => _isDarkMode ? ThemeMode.dark : ThemeMode.light;

  ThemeProvider() {
    _loadThemeMode();
  }

  void _loadThemeMode() {
    final savedMode = HiveService.getSetting(_themeKey);
    _isDarkMode = savedMode ?? false;
  }

  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    await HiveService.setSetting(_themeKey, _isDarkMode);
    notifyListeners();
  }

  Future<void> setDarkMode(bool isDark) async {
    _isDarkMode = isDark;
    await HiveService.setSetting(_themeKey, _isDarkMode);
    notifyListeners();
  }
}
