import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HarborColors {
  static const oceanDeep = Color(0xFF0B4F6C);
  static const sea = Color(0xFF1B7A9E);
  static const foam = Color(0xFFD6F0F7);
  static const sand = Color(0xFFE8D5B5);
  static const sandAccent = Color(0xFFC4A574);
  static const cream = Color(0xFFF7F3EC);
  static const ink = Color(0xFF1A2B32);
  static const muted = Color(0xFF5C6B73);
}

ThemeData buildHarborTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: HarborColors.sea,
      primary: HarborColors.oceanDeep,
      secondary: HarborColors.sandAccent,
      surface: Colors.white,
    ),
    scaffoldBackgroundColor: HarborColors.cream,
  );

  final textTheme = base.textTheme.copyWith(
    displayLarge: GoogleFonts.playfairDisplay(
      textStyle: base.textTheme.displayLarge,
      color: HarborColors.ink,
    ),
    displayMedium: GoogleFonts.playfairDisplay(
      textStyle: base.textTheme.displayMedium,
      color: HarborColors.ink,
    ),
    headlineMedium: GoogleFonts.playfairDisplay(
      textStyle: base.textTheme.headlineMedium,
      color: HarborColors.oceanDeep,
    ),
    headlineSmall: GoogleFonts.playfairDisplay(
      textStyle: base.textTheme.headlineSmall,
      color: HarborColors.oceanDeep,
    ),
    titleLarge: GoogleFonts.playfairDisplay(
      textStyle: base.textTheme.titleLarge,
      color: HarborColors.ink,
    ),
    bodyLarge: GoogleFonts.dmSans(
      textStyle: base.textTheme.bodyLarge,
      color: HarborColors.ink,
    ),
    bodyMedium: GoogleFonts.dmSans(
      textStyle: base.textTheme.bodyMedium,
      color: HarborColors.ink,
    ),
    bodySmall: GoogleFonts.dmSans(
      textStyle: base.textTheme.bodySmall,
      color: HarborColors.muted,
    ),
    labelLarge: GoogleFonts.dmSans(
      textStyle: base.textTheme.labelLarge,
      color: HarborColors.ink,
    ),
  );

  return base.copyWith(
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      backgroundColor: HarborColors.oceanDeep,
      foregroundColor: Colors.white,
      centerTitle: true,
      titleTextStyle: GoogleFonts.playfairDisplay(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 1.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: HarborColors.sea, width: 1.6),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: HarborColors.oceanDeep,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
  );
}
