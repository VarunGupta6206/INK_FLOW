import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_constants.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/responsive_utils.dart';
import 'ink_navigation_drawer.dart';
import 'bottom_nav_bar.dart';

/// Adaptive scaffold that switches between NavigationDrawer (tablet/desktop)
/// and BottomNavBar (mobile) based on screen width.
class AdaptiveScaffold extends StatefulWidget {
  const AdaptiveScaffold({
    super.key,
    required this.currentPath,
    required this.child,
  });

  final String currentPath;
  final Widget child;

  @override
  State<AdaptiveScaffold> createState() => _AdaptiveScaffoldState();
}

class _AdaptiveScaffoldState extends State<AdaptiveScaffold>
    with SingleTickerProviderStateMixin {
  bool _isSidebarExpanded = true;
  late final AnimationController _sidebarController;
  late final Animation<double> _sidebarAnimation;

  @override
  void initState() {
    super.initState();
    _sidebarController = AnimationController(
      vsync: this,
      duration: AppConstants.durationSidebarExpand,
    );
    _sidebarAnimation = CurvedAnimation(
      parent: _sidebarController,
      curve: AppConstants.springCurve,
    );
    _sidebarController.value = 1.0; // Start expanded
  }

  @override
  void dispose() {
    _sidebarController.dispose();
    super.dispose();
  }

  void _toggleSidebar() {
    setState(() {
      _isSidebarExpanded = !_isSidebarExpanded;
      if (_isSidebarExpanded) {
        _sidebarController.forward();
      } else {
        _sidebarController.reverse();
      }
    });
  }

  int _getSelectedIndex() {
    final path = widget.currentPath;
    if (path == '/') return 0;
    if (path.startsWith('/notebooks')) return 1;
    if (path.startsWith('/favorites')) return 2;
    if (path.startsWith('/tags')) return 3;
    if (path.startsWith('/settings')) return 4;
    return 0;
  }

  void _onDestinationSelected(int index) {
    switch (index) {
      case 0:
        context.go(AppRoutes.home);
      case 1:
        context.go(AppRoutes.notebooks);
      case 2:
        context.go(AppRoutes.favorites);
      case 3:
        context.go(AppRoutes.tags);
      case 4:
        context.go(AppRoutes.settings);
    }
  }

  @override
  Widget build(BuildContext context) {
    final showSidebar = ResponsiveUtils.showSidebar(context);
    final showBottomNav = ResponsiveUtils.showBottomNav(context);
    final selectedIndex = _getSelectedIndex();

    return Scaffold(
      body: Row(
        children: [
          // ─── Sidebar (Tablet/Desktop) ───
          if (showSidebar)
            AnimatedBuilder(
              animation: _sidebarAnimation,
              builder: (context, child) {
                final width = Tween<double>(
                  begin: AppConstants.sidebarCollapsedWidth,
                  end: AppConstants.sidebarWidth,
                ).evaluate(_sidebarAnimation);

                return SizedBox(
                  width: width,
                  child: InkNavigationDrawer(
                    selectedIndex: selectedIndex,
                    isExpanded: _isSidebarExpanded,
                    onDestinationSelected: _onDestinationSelected,
                    onToggle: _toggleSidebar,
                  ),
                );
              },
            ),

          // ─── Main Content ───
          Expanded(child: widget.child),
        ],
      ),

      // ─── Bottom Nav (Mobile) ───
      bottomNavigationBar: showBottomNav
          ? InkBottomNavBar(
              selectedIndex: selectedIndex,
              onDestinationSelected: _onDestinationSelected,
            )
          : null,
      extendBody: showBottomNav,
    );
  }
}
