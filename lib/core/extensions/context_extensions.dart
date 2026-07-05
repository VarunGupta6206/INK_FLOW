import 'package:flutter/material.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

/// Convenience extensions on BuildContext.
extension ContextExtensions on BuildContext {
  /// Quick access to [ThemeData].
  ThemeData get theme => Theme.of(this);

  /// Quick access to [ColorScheme].
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  /// Quick access to [TextTheme].
  TextTheme get textTheme => Theme.of(this).textTheme;

  /// Quick access to [MediaQueryData].
  MediaQueryData get mediaQuery => MediaQuery.of(this);

  /// Quick access to screen size.
  Size get screenSize => MediaQuery.sizeOf(this);

  /// Quick access to screen width.
  double get screenWidth => MediaQuery.sizeOf(this).width;

  /// Quick access to screen height.
  double get screenHeight => MediaQuery.sizeOf(this).height;

  /// Whether we're in dark mode.
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  /// Whether the screen is wider than 600dp (tablet+).
  bool get isWideScreen => screenWidth >= 600;

  /// Padding that accounts for safe area.
  EdgeInsets get safePadding => MediaQuery.paddingOf(this);

  /// View insets (keyboard).
  EdgeInsets get viewInsets => MediaQuery.viewInsetsOf(this);
}

/// Spacing helper extensions.
extension SpacingExtension on num {
  /// Horizontal SizedBox.
  SizedBox get horizontalSpace => SizedBox(width: toDouble());

  /// Vertical SizedBox.
  SizedBox get verticalSpace => SizedBox(height: toDouble());
}
