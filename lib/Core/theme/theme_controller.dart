import 'package:black_bird/Core/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  ThemeData _themeData = AppTheme.lightThemeMode;

  ThemeData get themeData => _themeData;

  set themeData(ThemeData theme) {
    _themeData = theme;
    update(); 
  }

  void toggleTheme() {
    if (_themeData == AppTheme.lightThemeMode) {
      themeData = AppTheme.darkThemeMode;
    } else {
      themeData = AppTheme.lightThemeMode;
    }
  }
}
