import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Shadow system matching the Stitch design patterns.
abstract final class AppShadows {
  /// Ghost outline — subtle border + ambient shadow used on cards.
  /// Stitch: `border: 1px solid outlineVariant` + `box-shadow: 0 12px 32px -4px rgba(0,0,0,0.04)`
  static BoxDecoration ghostOutline(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return BoxDecoration(
      border: Border.all(color: colorScheme.outlineVariant),
      borderRadius: BorderRadius.circular(12),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0A000000),
          blurRadius: 32,
          offset: Offset(0, 12),
          spreadRadius: -4,
        ),
      ],
    );
  }

  /// Notebook card shadow — subtle elevation for grid cards.
  /// Stitch: `0 4px 12px -2px rgba(0,0,0,0.05), 0 2px 4px -2px rgba(0,0,0,0.03)`
  static const List<BoxShadow> notebookCard = [
    BoxShadow(
      color: Color(0x0D000000),
      blurRadius: 12,
      offset: Offset(0, 4),
      spreadRadius: -2,
    ),
    BoxShadow(
      color: Color(0x08000000),
      blurRadius: 4,
      offset: Offset(0, 2),
      spreadRadius: -2,
    ),
  ];

  /// Hover elevation — cards lift on hover/press.
  /// Stitch: `0 12px 32px -4px rgba(0,0,0,0.08)`
  static const List<BoxShadow> hoverElevation = [
    BoxShadow(
      color: Color(0x14000000),
      blurRadius: 32,
      offset: Offset(0, 12),
      spreadRadius: -4,
    ),
  ];

  /// Toolbar shadow — floating toolbar/palette.
  /// Stitch: `0 8px 24px -4px rgba(0,0,0,0.06), 0 4px 12px -2px rgba(0,0,0,0.04)`
  static const List<BoxShadow> toolbar = [
    BoxShadow(
      color: Color(0x0F000000),
      blurRadius: 24,
      offset: Offset(0, 8),
      spreadRadius: -4,
    ),
    BoxShadow(
      color: Color(0x0A000000),
      blurRadius: 12,
      offset: Offset(0, 4),
      spreadRadius: -2,
    ),
  ];

  /// Bottom nav bar shadow.
  static const List<BoxShadow> bottomNav = [
    BoxShadow(
      color: Color(0x12000000),
      blurRadius: 16,
      offset: Offset(0, -4),
      spreadRadius: -2,
    ),
  ];

  /// Ghost outline decoration builder with custom border radius.
  static BoxDecoration ghostOutlineWith({
    required BuildContext context,
    double borderRadius = 12,
    Color? backgroundColor,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return BoxDecoration(
      color: backgroundColor,
      border: Border.all(color: colorScheme.outlineVariant),
      borderRadius: BorderRadius.circular(borderRadius),
      boxShadow: const [
        BoxShadow(
          color: Color(0x0A000000),
          blurRadius: 32,
          offset: Offset(0, 12),
          spreadRadius: -4,
        ),
      ],
    );
  }
}
