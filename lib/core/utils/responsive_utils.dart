import 'package:flutter/material.dart';

/// Responsive breakpoints and utilities for iPad-first adaptive layout.
enum DeviceType { mobile, tablet, desktop }

class ResponsiveUtils {
  const ResponsiveUtils._();

  /// Mobile: < 600dp
  static const double mobileBreakpoint = 600;

  /// Tablet: 600dp–1024dp
  static const double tabletBreakpoint = 1024;

  /// Desktop: > 1024dp
  static const double desktopBreakpoint = 1024;

  /// Returns the current device type based on screen width.
  static DeviceType getDeviceType(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < mobileBreakpoint) return DeviceType.mobile;
    if (width < desktopBreakpoint) return DeviceType.tablet;
    return DeviceType.desktop;
  }

  /// Whether the current layout should show the sidebar.
  static bool showSidebar(BuildContext context) {
    return getDeviceType(context) != DeviceType.mobile;
  }

  /// Whether the current layout should show bottom navigation.
  static bool showBottomNav(BuildContext context) {
    return getDeviceType(context) == DeviceType.mobile;
  }

  /// Returns the number of grid columns for notebook cards.
  static int notebookGridColumns(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < mobileBreakpoint) return 1;
    if (width < 900) return 2;
    if (width < 1200) return 3;
    return 4;
  }

  /// Returns the horizontal margin based on device type.
  static double horizontalMargin(BuildContext context) {
    return showSidebar(context) ? 48.0 : 16.0;
  }

  /// Whether the device is in landscape orientation.
  static bool isLandscape(BuildContext context) {
    return MediaQuery.orientationOf(context) == Orientation.landscape;
  }
}

/// Responsive layout builder widget.
class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  final Widget mobile;
  final Widget? tablet;
  final Widget? desktop;

  @override
  Widget build(BuildContext context) {
    final deviceType = ResponsiveUtils.getDeviceType(context);
    switch (deviceType) {
      case DeviceType.desktop:
        return desktop ?? tablet ?? mobile;
      case DeviceType.tablet:
        return tablet ?? mobile;
      case DeviceType.mobile:
        return mobile;
    }
  }
}
