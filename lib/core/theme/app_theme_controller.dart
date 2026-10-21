// ────────────────────────────────────────────────────────────────
// AppThemeController
// The theme mode the app is in and its persistence: the mode picked with the
// Dark Mode switch last time, else the phone's own setting. [load] runs
// before runApp so the first frame is already in the right theme; [mode]
// notifies the app whenever [change] switches it.
// ────────────────────────────────────────────────────────────────
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract final class AppThemeController {
  static const String _themePreferenceKey = 'app_theme_mode';

  /// The mode the app is in. Set by [load], then by [change].
  static final ValueNotifier<ThemeMode> mode = ValueNotifier(ThemeMode.system);

  /// The mode the app opened in (the value [load] read).
  static ThemeMode get initialMode => mode.value;

  /// Reads the saved mode into [mode]; falls back to [ThemeMode.system] when
  /// nothing is saved or storage cannot be read.
  static Future<void> load() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      final name = preferences.getString(_themePreferenceKey);
      mode.value = ThemeMode.values.firstWhere(
        (value) => value.name == name,
        orElse: () => ThemeMode.system,
      );
    } on Exception catch (_) {
      mode.value = ThemeMode.system;
    }
  }

  /// Switches the app to [next] and remembers it for the next launch. Also
  /// hands it to GetMaterialApp, whose own theme mode wins over the one it
  /// was built with.
  static Future<void> change(ThemeMode next) async {
    mode.value = next;
    Get.changeThemeMode(next);
    try {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setString(_themePreferenceKey, next.name);
    } on Exception catch (_) {
      // Not remembered (storage is blocked); the app still switches.
    }
  }
}
