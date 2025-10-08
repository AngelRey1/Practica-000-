import 'package:flutter/material.dart';
import 'package:counterapp/core/theme/button_styles.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF4A90E2);
  static ThemeData getTheme() => ThemeData(
        useMaterial3: true,
        colorSchemeSeed: primaryColor,
        appBarTheme: const AppBarTheme(
          backgroundColor: primaryColor,
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        iconButtonTheme: AppButtonStyles.iconButtonTheme,
        floatingActionButtonTheme: AppButtonStyles.floatingActionButtonTheme,
      );
}
