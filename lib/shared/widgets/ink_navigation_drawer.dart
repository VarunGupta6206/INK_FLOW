import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';

/// Navigation drawer matching Stitch design.
/// Fixed left sidebar with InkFlow branding, Library section, and nav items.
class InkNavigationDrawer extends StatelessWidget {
  const InkNavigationDrawer({
    super.key,
    required this.selectedIndex,
    required this.isExpanded,
    required this.onDestinationSelected,
    required this.onToggle,
  });

  final int selectedIndex;
  final bool isExpanded;
  final ValueChanged<int> onDestinationSelected;
  final VoidCallback onToggle;

  static const _destinations = [
    _NavItem(
      icon: Icons.home_outlined,
      selectedIcon: Icons.home,
      label: 'Home',
    ),
    _NavItem(
      icon: Icons.book_outlined,
      selectedIcon: Icons.book,
      label: 'Notebooks',
    ),
    _NavItem(
      icon: Icons.star_outline,
      selectedIcon: Icons.star,
      label: 'Favorites',
    ),
    _NavItem(
      icon: Icons.sell_outlined,
      selectedIcon: Icons.sell,
      label: 'Tags',
    ),
    _NavItem(
      icon: Icons.settings_outlined,
      selectedIcon: Icons.settings,
      label: 'Settings',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        border: Border(
          right: BorderSide(color: colorScheme.outlineVariant, width: 1),
        ),
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Header ───
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.md,
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.sm,
              ),
              child: AnimatedCrossFade(
                firstChild: Text(
                  AppConstants.appName,
                  style: AppTypography.headlineLg.copyWith(
                    color: colorScheme.primary,
                  ),
                ),
                secondChild: Icon(
                  Icons.edit_note,
                  color: colorScheme.primary,
                  size: 32,
                ),
                crossFadeState: isExpanded
                    ? CrossFadeState.showFirst
                    : CrossFadeState.showSecond,
                duration: AppConstants.durationSidebarExpand,
              ),
            ),

            if (isExpanded)
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  AppSpacing.md + AppSpacing.sm,
                  AppSpacing.lg,
                  AppSpacing.md,
                  AppSpacing.sm,
                ),
                child: Text(
                  'LIBRARY',
                  style: AppTypography.labelSm.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    letterSpacing: 2,
                  ),
                ),
              ),

            const SizedBox(height: AppSpacing.xs),

            // ─── Navigation Items ───
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                itemCount: _destinations.length,
                itemBuilder: (context, index) {
                  final item = _destinations[index];
                  final isSelected = selectedIndex == index;

                  return _DrawerItem(
                    icon: isSelected ? item.selectedIcon : item.icon,
                    label: item.label,
                    isSelected: isSelected,
                    isExpanded: isExpanded,
                    onTap: () => onDestinationSelected(index),
                  );
                },
              ),
            ),

            // ─── Toggle Button ───
            Padding(
              padding: const EdgeInsets.all(AppSpacing.sm),
              child: IconButton(
                onPressed: onToggle,
                icon: AnimatedRotation(
                  turns: isExpanded ? 0 : 0.5,
                  duration: AppConstants.durationSidebarExpand,
                  child: const Icon(Icons.chevron_left),
                ),
                style: IconButton.styleFrom(
                  foregroundColor: colorScheme.onSurfaceVariant,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Internal nav item model.
class _NavItem {
  const _NavItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
  });

  final IconData icon;
  final IconData selectedIcon;
  final String label;
}

/// Single drawer navigation item with selection animation.
class _DrawerItem extends StatelessWidget {
  const _DrawerItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.isExpanded,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final bool isExpanded;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs / 2),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(8),
          child: AnimatedContainer(
            duration: AppConstants.durationMedium,
            curve: AppConstants.springCurve,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: isSelected
                  ? colorScheme.secondaryContainer
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(8),
            ),
            transform: isSelected
                ? (Matrix4.identity()..translateByDouble(4.0, 0.0, 0.0, 1.0))
                : Matrix4.identity(),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 24,
                  color: isSelected
                      ? colorScheme.onSecondaryContainer
                      : colorScheme.onSurfaceVariant,
                ),
                if (isExpanded) ...[
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      label,
                      style: AppTypography.labelMd.copyWith(
                        color: isSelected
                            ? colorScheme.onSecondaryContainer
                            : colorScheme.onSurfaceVariant,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
