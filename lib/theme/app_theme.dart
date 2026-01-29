import 'package:flutter/material.dart';

/// Warna dan tema pastel untuk aplikasi budget.
class AppTheme {
  AppTheme._();

  // Background & surface - pink muda, krem
  static const Color backgroundLight = Color(0xFFFFF5F7);
  static const Color surfaceLight = Color(0xFFFFFBFB);
  static const Color cardLight = Color(0xFFFFF0F2);

  // Primary / tombol - nuansa lebih pekat (dusty rose, mauve)
  static const Color primary = Color(0xFFD4A5A5);
  static const Color primaryDark = Color(0xFFB87B7B);
  static const Color primaryDarker = Color(0xFF9B6B6B);

  // Aksen: hijau (pemasukan +), merah muda (pengeluaran -)
  static const Color income = Color(0xFF7BA67B);
  static const Color expense = Color(0xFFC97B7B);

  // Teks
  static const Color textPrimary = Color(0xFF4A3C3C);
  static const Color textSecondary = Color(0xFF6B5B5B);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.light(
        primary: primary,
        onPrimary: Colors.white,
        primaryContainer: primaryDark,
        onPrimaryContainer: Colors.white,
        surface: surfaceLight,
        onSurface: textPrimary,
        onSurfaceVariant: textSecondary,
        error: expense,
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: backgroundLight,
      appBarTheme: const AppBarTheme(
        backgroundColor: primary,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryDark,
          foregroundColor: Colors.white,
          elevation: 1,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: primaryDarker,
          side: const BorderSide(color: primaryDarker),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: cardLight,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primary, width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: primaryDark, width: 2),
        ),
        labelStyle: const TextStyle(color: textSecondary),
      ),
      cardTheme: CardThemeData(
        color: cardLight,
        elevation: 1,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
