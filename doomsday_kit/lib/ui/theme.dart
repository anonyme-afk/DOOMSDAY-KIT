import 'package:flutter/material.dart';

ThemeData buildDoomsdayTheme() {
  const primaryBg = Color(0xFF0D0F0B);
  const surfaceColor = Color(0xFF161A12);
  const accentGreen = Color(0xFF4CAF50);
  const dangerRed = Color(0xFFCF6679);
  const amberAlert = Color(0xFFFFA000);
  const textPrimary = Color(0xFFE8EDE4);
  const textSecondary = Color(0xFF8A9A82);

  return ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: primaryBg,
    primaryColor: accentGreen,
    colorScheme: const ColorScheme.dark(
      primary: accentGreen,
      secondary: amberAlert,
      surface: surfaceColor,
      error: dangerRed,
      onPrimary: Colors.black,
      onSurface: textPrimary,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: primaryBg,
      elevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontFamily: 'Roboto Condensed',
        fontSize: 20,
        fontWeight: FontWeight.bold,
        letterSpacing: 2.0,
        color: textPrimary,
      ),
    ),
    textTheme: const TextTheme(
      bodyLarge: TextStyle(fontFamily: 'JetBrains Mono', color: textPrimary),
      bodyMedium: TextStyle(fontFamily: 'JetBrains Mono', color: textSecondary),
      headlineSmall: TextStyle(
        fontFamily: 'Roboto Condensed', 
        fontWeight: FontWeight.bold,
        color: textPrimary,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: accentGreen,
        foregroundColor: Colors.black,
        shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        textStyle: const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5),
      ),
    ),
    cardTheme: CardTheme(
      color: surfaceColor,
      elevation: 0,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: accentGreen,
      linearTrackColor: surfaceColor,
    ),
  );
}
