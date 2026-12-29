
import 'package:flutter/material.dart';

class AppTheme {
  static const background = Color(0xFF10131C);
  static const surface = Color(0xFF191E2B);
  static const secondarySurface = Color(0xFF222A3A);
  static const accent = Color(0xFF8065F5);
  static const text = Color(0xFFF4F5FA);
  static const muted = Color(0xFF9299AC);
  static const success = Color(0xFF39C98A);

  static ThemeData get dark {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: accent,
        surface: surface,
        secondary: success,
      ),
      useMaterial3: true,
      appBarTheme: const AppBarTheme(
        backgroundColor: background,
        foregroundColor: text,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}
