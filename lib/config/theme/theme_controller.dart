// lib/controllers/theme_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:appointment_booking/config/theme/dark_theme.dart';
import 'package:appointment_booking/config/theme/light_theme.dart';

class ThemeController extends GetxController {
  final _box = GetStorage();
  final _key = 'isDarkMode';

  // This is now observable!
  final Rx<ThemeMode> _currentThemeMode = ThemeMode.system.obs;

  @override
  void onInit() {
    super.onInit();
    _loadSavedOrSystemTheme();
  }

  // Public getter
  ThemeMode get theme => _currentThemeMode.value;

  void _loadSavedOrSystemTheme() {
    final saved = _box.read(_key);
    if (saved == null) {
      _currentThemeMode.value = ThemeMode.system;
    } else {
      _currentThemeMode.value = saved ? ThemeMode.dark : ThemeMode.light;
    }
    _applyTheme();
  }

  void updateTheme(ThemeMode mode) {
    _currentThemeMode.value = mode;
    _applyTheme();
    update(); // For GetBuilder if used elsewhere
  }

  void _applyTheme() {
    final isDark = _currentThemeMode.value == ThemeMode.dark ||
        (_currentThemeMode.value == ThemeMode.system &&
            WidgetsBinding.instance.platformDispatcher.platformBrightness == Brightness.dark);

    Get.changeTheme(isDark ? darkTheme : lightTheme);
    Get.changeThemeMode(_currentThemeMode.value);
  }

  void switchTheme() {
    if (theme == ThemeMode.light) {
      saveAndApply(ThemeMode.dark);
    } else if (theme == ThemeMode.dark) {
      saveAndApply(ThemeMode.light);
    } else {
      final systemDark = MediaQuery.of(Get.context!).platformBrightness == Brightness.dark;
      saveAndApply(systemDark ? ThemeMode.light : ThemeMode.dark);
    }
  }

  void forceDark() => saveAndApply(ThemeMode.dark);
  void forceLight() => saveAndApply(ThemeMode.light);

  void saveAndApply(ThemeMode mode) {
    _currentThemeMode.value = mode;
    final isDark = mode == ThemeMode.dark;
    _box.write(_key, isDark);
    _applyTheme();
    update();
  }
}