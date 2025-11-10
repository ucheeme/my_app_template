import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import 'dark_theme.dart';
import 'light_theme.dart';


class AppTheme with ChangeNotifier { // Use ChangeNotifier
  // Private constructor to prevent external instantiation
  AppTheme._();

  // Static instance to hold the single instance of the class
  static final AppTheme _instance = AppTheme._();

  // Factory constructor to provide the single instance
  factory AppTheme() {
    return _instance;
  }

  // Private field to store the current theme
  ThemeMode _themeMode = ThemeMode.system; // Default to system mode
  ThemeData _currentTheme = lightTheme;


  // Getter for the current ThemeMode
  ThemeMode get themeMode => _themeMode;

  // Getter for the default app theme
  ThemeData get defaultAppTheme {
    // Determine theme based on ThemeMode
    switch (_themeMode) {
      case ThemeMode.dark:
        return darkTheme;
      case ThemeMode.light:
        return lightTheme;
      case ThemeMode.system:
      // Use platform brightness to determine system theme
      final platformBrightness = SchedulerBinding.instance.platformDispatcher.platformBrightness;
        return platformBrightness == Brightness.dark ? darkTheme : lightTheme;
    }
  }

  // Method to set the theme mode
  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    _currentTheme = _getThemeDataForMode(mode);
    notifyListeners(); // Notify listeners that the theme has changed
  }

  // Helper method to get ThemeData based on ThemeMode
  ThemeData _getThemeDataForMode(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.dark:
        return darkTheme;
      case ThemeMode.light:
        return lightTheme;
      case ThemeMode.system:
      final platformBrightness = SchedulerBinding.instance.platformDispatcher.platformBrightness;
        return platformBrightness == Brightness.dark ? darkTheme : lightTheme;
    }
  }
}

