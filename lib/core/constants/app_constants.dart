import 'package:flutter/animation.dart';

/// App-wide constants for InkFlow.
abstract final class AppConstants {
  /// Navigation drawer width on desktop.
  static const double sidebarWidth = 280;

  /// Collapsed sidebar width (icon-only).
  static const double sidebarCollapsedWidth = 72;

  /// Maximum content width for centered layouts.
  static const double maxContentWidth = 1000;

  /// Maximum content width for notebook grids.
  static const double maxGridContentWidth = 1200;

  /// Bottom nav bar height.
  static const double bottomNavHeight = 64;

  /// Floating toolbar height.
  static const double toolbarHeight = 56;

  /// Notebook card cover image height.
  static const double notebookCoverHeight = 192;

  /// File card minimum width.
  static const double fileCardMinWidth = 240;

  /// File card minimum width on desktop.
  static const double fileCardMinWidthDesktop = 280;

  /// File card height.
  static const double fileCardHeight = 200;

  /// Profile avatar size.
  static const double profileAvatarSize = 96;

  /// App name.
  static const String appName = 'InkFlow';

  /// Animation durations.
  static const Duration durationFast = Duration(milliseconds: 150);
  static const Duration durationMedium = Duration(milliseconds: 200);
  static const Duration durationSlow = Duration(milliseconds: 300);
  static const Duration durationThemeSwitch = Duration(milliseconds: 400);
  static const Duration durationSplash = Duration(milliseconds: 3500);
  static const Duration durationSidebarExpand = Duration(milliseconds: 300);

  /// Spring curve for animations.
  static const Curve springCurve = Curves.easeOutCubic;

  /// Subtle spring curve.
  static const Curve subtleSpring = Curves.easeOutBack;

  // ─── Editor ───

  /// Default canvas logical width (infinite-feel with scroll).
  static const double canvasWidth = 2048;

  /// Default canvas logical height.
  static const double canvasHeight = 2048;

  /// Page navigator sidebar width.
  static const double pageNavigatorWidth = 120;

  /// Auto-save debounce duration in seconds.
  static const int autoSaveDebounceSeconds = 5;

  /// Minimum stroke thickness in points.
  static const double minStrokeThickness = 1.0;

  /// Maximum stroke thickness in points.
  static const double maxStrokeThickness = 24.0;

  /// Minimum canvas zoom scale.
  static const double canvasMinScale = 0.5;

  /// Maximum canvas zoom scale.
  static const double canvasMaxScale = 4.0;
}
