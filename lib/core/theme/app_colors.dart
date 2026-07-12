import 'package:flutter/material.dart';

/// InkFlow color system extracted from Stitch design.
/// Follows Material 3 color scheme with "Analog Digitalism" aesthetic.
abstract final class AppColors {
  // ──────────────────────────────────────────────
  // Light Theme Colors
  // ──────────────────────────────────────────────

  static const Color primary = Color(0xFF162839);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFF2C3E50);
  static const Color onPrimaryContainer = Color(0xFF96A9BE);
  static const Color primaryFixed = Color(0xFFD1E4FB);
  static const Color primaryFixedDim = Color(0xFFB5C8DF);

  static const Color secondary = Color(0xFF735C00);
  static const Color onSecondary = Color(0xFFFFFFFF);
  static const Color secondaryContainer = Color(0xFFFED65B);
  static const Color onSecondaryContainer = Color(0xFF745C00);
  static const Color secondaryFixed = Color(0xFFFFE088);
  static const Color secondaryFixedDim = Color(0xFFE9C349);

  static const Color tertiary = Color(0xFF252728);
  static const Color onTertiary = Color(0xFFFFFFFF);
  static const Color tertiaryContainer = Color(0xFF3A3D3E);
  static const Color onTertiaryContainer = Color(0xFFA6A7A8);
  static const Color tertiaryFixed = Color(0xFFE1E3E4);
  static const Color tertiaryFixedDim = Color(0xFFC5C7C8);

  static const Color error = Color(0xFFBA1A1A);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color errorContainer = Color(0xFFFFDAD6);
  static const Color onErrorContainer = Color(0xFF93000A);

  static const Color background = Color(0xFFFBF9F8);
  static const Color onBackground = Color(0xFF1B1C1C);

  static const Color surface = Color(0xFFFBF9F8);
  static const Color onSurface = Color(0xFF1B1C1C);
  static const Color onSurfaceVariant = Color(0xFF43474C);
  static const Color surfaceVariant = Color(0xFFE4E2E2);
  static const Color surfaceBright = Color(0xFFFBF9F8);
  static const Color surfaceDim = Color(0xFFDBD9D9);
  static const Color surfaceTint = Color(0xFF4E6073);

  static const Color surfaceContainerLowest = Color(0xFFFFFFFF);
  static const Color surfaceContainerLow = Color(0xFFF5F3F3);
  static const Color surfaceContainer = Color(0xFFEFEDED);
  static const Color surfaceContainerHigh = Color(0xFFEAE8E7);
  static const Color surfaceContainerHighest = Color(0xFFE4E2E2);

  static const Color outline = Color(0xFF74777D);
  static const Color outlineVariant = Color(0xFFC4C6CD);

  static const Color inverseSurface = Color(0xFF303030);
  static const Color inverseOnSurface = Color(0xFFF2F0F0);
  static const Color inversePrimary = Color(0xFFB5C8DF);

  // ──────────────────────────────────────────────
  // Dark Theme Colors
  // ──────────────────────────────────────────────

  static const Color darkPrimary = Color(0xFFB5C8DF);
  static const Color darkOnPrimary = Color(0xFF091D2E);
  static const Color darkPrimaryContainer = Color(0xFF36485B);
  static const Color darkOnPrimaryContainer = Color(0xFFD1E4FB);

  static const Color darkSecondary = Color(0xFFE9C349);
  static const Color darkOnSecondary = Color(0xFF241A00);
  static const Color darkSecondaryContainer = Color(0xFF574500);
  static const Color darkOnSecondaryContainer = Color(0xFFFFE088);

  static const Color darkTertiary = Color(0xFFC5C7C8);
  static const Color darkOnTertiary = Color(0xFF191C1D);
  static const Color darkTertiaryContainer = Color(0xFF454748);
  static const Color darkOnTertiaryContainer = Color(0xFFE1E3E4);

  static const Color darkBackground = Color(0xFF1B1C1C);
  static const Color darkOnBackground = Color(0xFFE4E2E2);

  static const Color darkSurface = Color(0xFF1B1C1C);
  static const Color darkOnSurface = Color(0xFFE4E2E2);
  static const Color darkOnSurfaceVariant = Color(0xFFC4C6CD);

  static const Color darkSurfaceContainerLowest = Color(0xFF111212);
  static const Color darkSurfaceContainerLow = Color(0xFF1E1F1F);
  static const Color darkSurfaceContainer = Color(0xFF252626);
  static const Color darkSurfaceContainerHigh = Color(0xFF2F3030);
  static const Color darkSurfaceContainerHighest = Color(0xFF3A3B3B);

  static const Color darkOutline = Color(0xFF8E9197);
  static const Color darkOutlineVariant = Color(0xFF43474C);

  // ──────────────────────────────────────────────
  // Ink Colors (for editor palette)
  // ──────────────────────────────────────────────

  static const Color inkDeepNavy = Color(0xFF162839);
  static const Color inkRed = Color(0xFFBA1A1A);
  static const Color inkGold = Color(0xFF735C00);
  static const Color inkBlack = Color(0xFF1B1C1C);
  static const Color inkCharcoal = Color(0xFF3A3D3E);
  static const Color inkSlate = Color(0xFF43474C);
  static const Color inkForest = Color(0xFF2D6A4F);
  static const Color inkTeal = Color(0xFF0F7B6C);
  static const Color inkOcean = Color(0xFF1565C0);
  static const Color inkPlum = Color(0xFF6A1B9A);
  static const Color inkRose = Color(0xFFC62828);
  static const Color inkAmber = Color(0xFFFFA000);

  /// Curated 12-color palette for the editor color picker.
  static const List<Color> editorPalette = [
    inkBlack,
    inkDeepNavy,
    inkCharcoal,
    inkSlate,
    inkForest,
    inkTeal,
    inkOcean,
    inkPlum,
    inkRed,
    inkRose,
    inkGold,
    inkAmber,
  ];

  // ──────────────────────────────────────────────
  // Material 3 Color Schemes
  // ──────────────────────────────────────────────

  static ColorScheme get lightColorScheme => const ColorScheme(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: onPrimary,
    primaryContainer: primaryContainer,
    onPrimaryContainer: onPrimaryContainer,
    secondary: secondary,
    onSecondary: onSecondary,
    secondaryContainer: secondaryContainer,
    onSecondaryContainer: onSecondaryContainer,
    tertiary: tertiary,
    onTertiary: onTertiary,
    tertiaryContainer: tertiaryContainer,
    onTertiaryContainer: onTertiaryContainer,
    error: error,
    onError: onError,
    errorContainer: errorContainer,
    onErrorContainer: onErrorContainer,
    surface: surface,
    onSurface: onSurface,
    onSurfaceVariant: onSurfaceVariant,
    outline: outline,
    outlineVariant: outlineVariant,
    inverseSurface: inverseSurface,
    onInverseSurface: inverseOnSurface,
    inversePrimary: inversePrimary,
    surfaceTint: surfaceTint,
    surfaceContainerLowest: surfaceContainerLowest,
    surfaceContainerLow: surfaceContainerLow,
    surfaceContainer: surfaceContainer,
    surfaceContainerHigh: surfaceContainerHigh,
    surfaceContainerHighest: surfaceContainerHighest,
    surfaceBright: surfaceBright,
    surfaceDim: surfaceDim,
  );

  static ColorScheme get darkColorScheme => const ColorScheme(
    brightness: Brightness.dark,
    primary: darkPrimary,
    onPrimary: darkOnPrimary,
    primaryContainer: darkPrimaryContainer,
    onPrimaryContainer: darkOnPrimaryContainer,
    secondary: darkSecondary,
    onSecondary: darkOnSecondary,
    secondaryContainer: darkSecondaryContainer,
    onSecondaryContainer: darkOnSecondaryContainer,
    tertiary: darkTertiary,
    onTertiary: darkOnTertiary,
    tertiaryContainer: darkTertiaryContainer,
    onTertiaryContainer: darkOnTertiaryContainer,
    error: error,
    onError: onError,
    errorContainer: errorContainer,
    onErrorContainer: onErrorContainer,
    surface: darkSurface,
    onSurface: darkOnSurface,
    onSurfaceVariant: darkOnSurfaceVariant,
    outline: darkOutline,
    outlineVariant: darkOutlineVariant,
    inverseSurface: Color(0xFFE4E2E2),
    onInverseSurface: Color(0xFF303030),
    inversePrimary: primary,
    surfaceTint: primaryFixedDim,
    surfaceContainerLowest: darkSurfaceContainerLowest,
    surfaceContainerLow: darkSurfaceContainerLow,
    surfaceContainer: darkSurfaceContainer,
    surfaceContainerHigh: darkSurfaceContainerHigh,
    surfaceContainerHighest: darkSurfaceContainerHighest,
    surfaceBright: Color(0xFF3A3B3B),
    surfaceDim: darkSurface,
  );
}
