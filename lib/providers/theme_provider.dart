import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:multi_converter_pwa/services/theme_service.dart';

/// StateNotifier for managing theme mode
class ThemeNotifier extends StateNotifier<ThemeMode> {
  ThemeNotifier() : super(ThemeService.getThemeMode());

  /// Change theme mode and persist to storage
  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await ThemeService.setThemeMode(mode);
  }
}

/// Provider for theme mode
final themeProvider = StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  return ThemeNotifier();
});
