import 'package:flutter/material.dart';
import 'package:motivatinal_app/core/services/hive_service.dart';

class ThemeProvider extends ChangeNotifier {
  static const String _themeKey = 'app_theme_mode';

  ThemeMode _themeMode = ThemeMode.system;

  ThemeMode get themeMode => _themeMode;

  ThemeProvider() {
    _loadThemeMode();
  }

  void _loadThemeMode() {
    final savedMode = HiveService.getSetting(_themeKey) as String?;
    if (savedMode != null) {
      _themeMode = ThemeMode.values.byName(savedMode);
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await HiveService.setSetting(_themeKey, mode.name);
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    if (_themeMode == ThemeMode.light) {
      _themeMode = ThemeMode.dark;
    } else if (_themeMode == ThemeMode.dark) {
      _themeMode = ThemeMode.light;
    }
    await HiveService.setSetting(_themeKey, _themeMode.name);
    notifyListeners();
  }
}
