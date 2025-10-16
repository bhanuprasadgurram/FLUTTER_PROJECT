/// Custom typography and text styles for N-Queens puzzle game
///
/// This file contains:
/// - Text theme configuration
/// - Custom text styles for different UI elements
/// - Font weight and size constants

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Application text theme using Google Fonts
class AppTextTheme {
  /// Get the complete text theme for the app
  static TextTheme getTextTheme() {
    return GoogleFonts.poppinsTextTheme().copyWith(
      displayLarge: GoogleFonts.poppins(
        fontSize: 48,
        fontWeight: FontWeight.bold,
        letterSpacing: -1.5,
      ),
      displayMedium: GoogleFonts.poppins(
        fontSize: 36,
        fontWeight: FontWeight.bold,
        letterSpacing: -0.5,
      ),
      displaySmall: GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.w600,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w600,
      ),
      titleMedium: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
      bodyLarge: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.normal,
      ),
      bodyMedium: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.normal,
      ),
      labelLarge: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      ),
    );
  }
}

/// Custom text styles for specific UI components
class AppTextStyles {
  /// Title style for the main app header
  static TextStyle get appTitle => GoogleFonts.poppins(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: Colors.deepPurple,
        letterSpacing: -0.5,
      );

  /// Subtitle style for descriptive text
  static TextStyle get subtitle => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: Colors.grey.shade600,
      );

  /// Button text style
  static TextStyle get button => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.5,
      );

  /// Success message style
  static TextStyle get successMessage => GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.bold,
        color: Colors.green,
      );

  /// Error or conflict message style
  static TextStyle get errorMessage => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: Colors.red.shade700,
      );

  /// Stats value style
  static TextStyle get statsValue => GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      );

  /// Stats label style
  static TextStyle get statsLabel => GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: Colors.grey.shade600,
      );

  /// Dialog title style
  static TextStyle get dialogTitle => GoogleFonts.poppins(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      );

  /// Dialog content style
  static TextStyle get dialogContent => GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: Colors.grey.shade700,
        height: 1.5,
      );
}

/// Font weight constants
class AppFontWeights {
  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semiBold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;
}

/// Font size constants
class AppFontSizes {
  static const double tiny = 10.0;
  static const double small = 12.0;
  static const double medium = 14.0;
  static const double large = 16.0;
  static const double xLarge = 18.0;
  static const double xxLarge = 20.0;
  static const double huge = 24.0;
  static const double giant = 32.0;
}
