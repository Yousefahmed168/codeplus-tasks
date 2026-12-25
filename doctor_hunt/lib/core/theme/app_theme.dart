import 'package:flutter/material.dart';

import 'app_dark_theme.dart';
import 'app_light_theme.dart';

/// Application Theme Configuration
/// Provides Light and Dark theme configurations
class AppTheme {
  // Private constructor to prevent instantiation
  AppTheme._();

  /// Light Theme Configuration
  static ThemeData get lightTheme => buildAppLightTheme();

  /// Dark Theme Configuration
  static ThemeData get darkTheme => buildAppDarkTheme();
}
