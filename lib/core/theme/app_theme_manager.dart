import 'package:flutter/material.dart';
import 'app_color.dart';

abstract class AppThemeManager {
  static ThemeData lightThem = ThemeData(
    scaffoldBackgroundColor: AppColors.white,
    textTheme: const TextTheme(),
  );
}
