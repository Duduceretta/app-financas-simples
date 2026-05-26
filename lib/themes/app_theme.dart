import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF24389C),
        primary: const Color(0xFF24389C),
        error: const Color(0xFFBA1A1A),
        surface: const Color(0xFFFBF8FF),
      ),
    );
  }
}