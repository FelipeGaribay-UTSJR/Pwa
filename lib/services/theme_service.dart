import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeService {
  static const String _themeModeKey = 'theme_mode';
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  /// Get saved theme mode
  static ThemeMode getThemeMode() {
    if (_prefs == null) return ThemeMode.system;
    
    final themeModeString = _prefs!.getString(_themeModeKey);
    if (themeModeString == null) return ThemeMode.system;

    switch (themeModeString) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  /// Save theme mode preference
  static Future<void> setThemeMode(ThemeMode mode) async {
    if (_prefs == null) return;

    String modeString;
    switch (mode) {
      case ThemeMode.light:
        modeString = 'light';
        break;
      case ThemeMode.dark:
        modeString = 'dark';
        break;
      case ThemeMode.system:
      default:
        modeString = 'system';
        break;
    }

    await _prefs!.setString(_themeModeKey, modeString);
  }
}
