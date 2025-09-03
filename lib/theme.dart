import 'package:flutter/material.dart';

/// ====== KOLORY W JEDNYM MIEJSCU ======
/// Zmieniasz te stałe i cała aplikacja dostaje nową paletę.
class AppColors {
  static const primary = Color(0xFF346751); // akcent (zielonkawy)
  static const secondary = Color(0xFFC84B31); // drugi akcent (pomarańcz)
  static const background = Color(0xFF161616); // tło ekranów
  static const surface = Color(0xFF1E1E1E); // karty/pola
  static const outline = Color(0xFF1E4033); // cienkie linie/obramowania
  static const textPrimary = Color(0xFFECDBBA); // jasny beż do tekstu
}

/// ====== DARK THEME (Material 3) ======
class AppTheme {
  static ThemeData get dark {
    // Bazowy ColorScheme z akcentu + tryb ciemny
    final base = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    );

    // Delikatne podmiany, żeby spiąć z naszą paletą
    final scheme = base.copyWith(
      primary: AppColors.primary,
      secondary: AppColors.secondary,
      background: AppColors.background,
      surface: AppColors.surface,
      outline: AppColors.outline,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.background,

      // Teksty
      textTheme: Typography.whiteMountainView.apply(
        bodyColor: AppColors.textPrimary,
        displayColor: AppColors.textPrimary,
      ),

      // AppBar
      appBarTheme: const AppBarTheme(
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        centerTitle: false,
      ),

      // Karty / dialogi
      cardTheme: CardThemeData(
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      // Przyciski
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: scheme.primary,
          foregroundColor: scheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: scheme.primary,
          side: BorderSide(color: scheme.outline.withOpacity(0.6)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),

      // Pola tekstowe
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: scheme.surface.withOpacity(0.6),
        hintStyle: TextStyle(color: scheme.onSurface.withOpacity(0.6)),
        border: _inputBorder(scheme),
        enabledBorder: _inputBorder(scheme),
        focusedBorder: _inputBorder(scheme, focused: true),
        labelStyle: TextStyle(color: scheme.onSurface.withOpacity(0.8)),
      ),

      // ListTile / Divider / Slider
      listTileTheme: ListTileThemeData(
        iconColor: scheme.onSurface,
        textColor: scheme.onSurface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      dividerTheme: DividerThemeData(
        color: scheme.outline.withOpacity(0.2),
        thickness: 1,
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: scheme.primary,
        thumbColor: scheme.primary,
        overlayColor: scheme.primary.withOpacity(0.2),
        valueIndicatorColor: scheme.primary,
      ),

      // Progress
      progressIndicatorTheme: ProgressIndicatorThemeData(color: scheme.primary),
    );
  }

  static OutlineInputBorder _inputBorder(
    ColorScheme scheme, {
    bool focused = false,
  }) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide(
        color: focused ? scheme.primary : scheme.outline.withOpacity(0.4),
        width: focused ? 2 : 1,
      ),
    );
  }
}
