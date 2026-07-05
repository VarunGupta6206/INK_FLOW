import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// InkFlow typography system.
/// Headlines: Source Serif 4 (editorial serif)
/// Body/Labels: Inter (clean sans-serif)
abstract final class AppTypography {
  /// Creates the full TextTheme matching the Stitch design tokens.
  static TextTheme get textTheme => TextTheme(
        // Display styles (using Source Serif 4)
        displayLarge: _sourceSerif(
          fontSize: 57,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.25,
          height: 64 / 57,
        ),
        displayMedium: _sourceSerif(
          fontSize: 45,
          fontWeight: FontWeight.w600,
          height: 52 / 45,
        ),
        displaySmall: _sourceSerif(
          fontSize: 36,
          fontWeight: FontWeight.w600,
          height: 44 / 36,
        ),

        // Headline styles (Source Serif 4 — matching Stitch tokens)
        headlineLarge: _sourceSerif(
          fontSize: 32,
          fontWeight: FontWeight.w600,
          letterSpacing: -0.01 * 32,
          height: 40 / 32,
        ),
        headlineMedium: _sourceSerif(
          fontSize: 24,
          fontWeight: FontWeight.w500,
          height: 32 / 24,
        ),
        headlineSmall: _sourceSerif(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          height: 28 / 20,
        ),

        // Title styles (Inter)
        titleLarge: _inter(
          fontSize: 22,
          fontWeight: FontWeight.w500,
          height: 28 / 22,
        ),
        titleMedium: _inter(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.15,
          height: 24 / 16,
        ),
        titleSmall: _inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.1,
          height: 20 / 14,
        ),

        // Body styles (Inter — matching body-lg and body-md)
        bodyLarge: _inter(
          fontSize: 18,
          fontWeight: FontWeight.w400,
          height: 28 / 18,
        ),
        bodyMedium: _inter(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          height: 24 / 16,
        ),
        bodySmall: _inter(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          height: 20 / 14,
        ),

        // Label styles (Inter — matching label-md and label-sm)
        labelLarge: _inter(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.01 * 14,
          height: 20 / 14,
        ),
        labelMedium: _inter(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          letterSpacing: 0.5,
          height: 16 / 12,
        ),
        labelSmall: _inter(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.03 * 12,
          height: 16 / 12,
        ),
      );

  // ──────────────────────────────────────────────
  // Custom styles matching exact Stitch tokens
  // ──────────────────────────────────────────────

  /// headline-xl: 40px / Source Serif 4 / 600 / -0.02em
  static TextStyle get headlineXl => _sourceSerif(
        fontSize: 40,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.02 * 40,
        height: 48 / 40,
      );

  /// headline-lg: 32px / Source Serif 4 / 600 / -0.01em
  static TextStyle get headlineLg => _sourceSerif(
        fontSize: 32,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.01 * 32,
        height: 40 / 32,
      );

  /// headline-lg-mobile: 28px / Source Serif 4 / 600
  static TextStyle get headlineLgMobile => _sourceSerif(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        height: 36 / 28,
      );

  /// headline-md: 24px / Source Serif 4 / 500
  static TextStyle get headlineMd => _sourceSerif(
        fontSize: 24,
        fontWeight: FontWeight.w500,
        height: 32 / 24,
      );

  /// body-lg: 18px / Inter / 400
  static TextStyle get bodyLg => _inter(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        height: 28 / 18,
      );

  /// body-md: 16px / Inter / 400
  static TextStyle get bodyMd => _inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 24 / 16,
      );

  /// label-md: 14px / Inter / 500 / 0.01em
  static TextStyle get labelMd => _inter(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.01 * 14,
        height: 20 / 14,
      );

  /// label-sm: 12px / Inter / 600 / 0.03em
  static TextStyle get labelSm => _inter(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.03 * 12,
        height: 16 / 12,
      );

  // ──────────────────────────────────────────────
  // Font builders
  // ──────────────────────────────────────────────

  static TextStyle _sourceSerif({
    required double fontSize,
    required FontWeight fontWeight,
    double? letterSpacing,
    double? height,
  }) {
    return GoogleFonts.sourceSerif4(
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
    );
  }

  static TextStyle _inter({
    required double fontSize,
    required FontWeight fontWeight,
    double? letterSpacing,
    double? height,
  }) {
    return GoogleFonts.inter(
      fontSize: fontSize,
      fontWeight: fontWeight,
      letterSpacing: letterSpacing,
      height: height,
    );
  }
}
