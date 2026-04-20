import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Brand Colors (The Kinetic Garden)
  static const Color primary = Color(0xFF006B18);
  static const Color primaryContainer = Color(0xFF69F96C);
  static const Color onPrimaryContainer = Color(0xFF005C13);
  
  static const Color secondary = Color(0xFF954400);
  static const Color secondaryContainer = Color(0xFFFFC5A4);
  static const Color onSecondaryContainer = Color(0xFF763500);
  
  static const Color tertiary = Color(0xFF006479);
  static const Color tertiaryContainer = Color(0xFF40CEF3);
  
  static const Color background = Color(0xFFDEFFE1);
  static const Color onBackground = Color(0xFF0C361C);
  
  static const Color surface = Color(0xFFDEFFE1);
  static const Color surfaceContainerLow = Color(0xFFCAFDD3);
  static const Color surfaceContainer = Color(0xFFBEF5C9);
  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceVariant = Color(0xFFADEBBA);
  
  static const Color outlineVariant = Color(0xFF8CB794);
  
  static const Color error = Color(0xFFBA1A1A);
  static const Color errorContainer = Color(0xFFF95630);
  static const Color onPrimary = Color(0xFFFFFFFF);

  // Gradient for Primary Buttons
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, primaryContainer],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      colorScheme: const ColorScheme.light(
        primary: primary,
        primaryContainer: primaryContainer,
        onPrimaryContainer: onPrimaryContainer,
        secondary: secondary,
        secondaryContainer: secondaryContainer,
        onSecondaryContainer: onSecondaryContainer,
        tertiary: tertiary,
        tertiaryContainer: tertiaryContainer,
        surface: surface,
        onSurface: onBackground,
        errorContainer: errorContainer,
      ),
      scaffoldBackgroundColor: background,
      
      // Typography
      textTheme: GoogleFonts.beVietnamProTextTheme().copyWith(
        displayLarge: GoogleFonts.plusJakartaSans(
          color: onBackground,
          fontWeight: FontWeight.bold,
        ),
        displayMedium: GoogleFonts.plusJakartaSans(
          color: onBackground,
          fontWeight: FontWeight.bold,
        ),
        headlineLarge: GoogleFonts.plusJakartaSans(
          color: onBackground,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: GoogleFonts.plusJakartaSans(
          color: onBackground,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: GoogleFonts.plusJakartaSans(
          color: onBackground,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: GoogleFonts.beVietnamPro(color: onBackground),
        bodyMedium: GoogleFonts.beVietnamPro(color: onBackground),
        labelSmall: GoogleFonts.beVietnamPro(color: onBackground),
      ),
      
      appBarTheme: AppBarTheme(
        backgroundColor: background,
        foregroundColor: onBackground,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          color: onBackground,
          fontWeight: FontWeight.w600,
          fontSize: 22,
        ),
      ),
      
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryContainer, // Default fallback
          foregroundColor: primary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(32), // lg: 2rem
          ),
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          textStyle: GoogleFonts.plusJakartaSans(
            fontWeight: FontWeight.bold, 
            fontSize: 16,
          ),
        ),
      ),
      
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surfaceContainerLow,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(24),
          borderSide: BorderSide(color: primary.withOpacity(0.2), width: 2), // Ghost border
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 20,
        ),
      ),
      
      cardTheme: CardThemeData(
        color: surfaceContainerLowest,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
        margin: EdgeInsets.zero,
      ),
      
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: surfaceContainerLowest.withOpacity(0.8),
        selectedItemColor: primary,
        unselectedItemColor: onBackground.withOpacity(0.4),
        elevation: 0,
        type: BottomNavigationBarType.fixed,
      ),
      
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: primaryContainer,
        foregroundColor: primary,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
        ),
      ),
    );
  }
}
