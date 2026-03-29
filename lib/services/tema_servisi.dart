// lib/services/tema_servisi.dart

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TemaServisi extends ChangeNotifier {
  static const String _themeKey = 'app_theme_mode';

  ThemeMode _themeMode = ThemeMode.dark; // Varsayılan: koyu tema

  ThemeMode get themeMode => _themeMode;
  bool get isDark => _themeMode == ThemeMode.dark;

  TemaServisi() {
    _loadTheme();
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final savedMode = prefs.getString(_themeKey);
    if (savedMode == 'light') {
      _themeMode = ThemeMode.light;
    } else if (savedMode == 'system') {
      _themeMode = ThemeMode.system;
    } else {
      _themeMode = ThemeMode.dark;
    }
    notifyListeners();
  }

  Future<void> setTheme(ThemeMode mode) async {
    _themeMode = mode;
    notifyListeners();
    final prefs = await SharedPreferences.getInstance();
    switch (mode) {
      case ThemeMode.light:
        await prefs.setString(_themeKey, 'light');
        break;
      case ThemeMode.system:
        await prefs.setString(_themeKey, 'system');
        break;
      default:
        await prefs.setString(_themeKey, 'dark');
    }
  }

  Future<void> toggle() async {
    await setTheme(isDark ? ThemeMode.light : ThemeMode.dark);
  }

  // ─── Renk sabitleri (her iki tema için) ────────────────────────────

  static const darkGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF0D1B2A), Color(0xFF1B2838), Color(0xFF0A3D62)],
  );

  static const lightGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFE8F4FD), Color(0xFFD6EAF8), Color(0xFFAED6F1)],
  );

  LinearGradient get bgGradient => isDark ? darkGradient : lightGradient;

  Color get cardColor =>
      isDark ? Colors.white.withOpacity(0.07) : Colors.white.withOpacity(0.75);

  Color get cardBorder =>
      isDark ? Colors.white24 : Colors.blue.withOpacity(0.2);

  Color get primaryText => isDark ? Colors.white : const Color(0xFF1A1A2E);

  Color get secondaryText =>
      isDark ? Colors.white.withOpacity(0.6) : Colors.black54;

  Color get accentColor => isDark ? Colors.cyanAccent : const Color(0xFF0052CC);
}
