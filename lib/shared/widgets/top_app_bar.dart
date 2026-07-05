import 'package:flutter/material.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';
import '../../core/utils/responsive_utils.dart';

/// Reusable top app bar matching Stitch design.
/// Mobile: hamburger + title + search. Desktop: context title + actions.
class InkTopAppBar extends StatelessWidget implements PreferredSizeWidget {
  const InkTopAppBar({
    super.key,
    required this.title,
    this.showMenuButton = true,
    this.onMenuPressed,
    this.onSearchPressed,
    this.actions,
  });

  final String title;
  final bool showMenuButton;
  final VoidCallback? onMenuPressed;
  final VoidCallback? onSearchPressed;
  final List<Widget>? actions;

  @override
  Size get preferredSize => const Size.fromHeight(64);

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final isMobile = ResponsiveUtils.getDeviceType(context) == DeviceType.mobile;

    return SafeArea(
      bottom: false,
      child: Container(
        height: preferredSize.height,
        padding: EdgeInsets.symmetric(
          horizontal: isMobile ? AppSpacing.md : AppSpacing.lg,
        ),
        child: Row(
          children: [
            if (isMobile && showMenuButton)
              IconButton(
                onPressed: onMenuPressed,
                icon: Icon(
                  Icons.menu,
                  color: colorScheme.primary,
                ),
              ),
            if (isMobile)
              Expanded(
                child: Center(
                  child: Text(
                    title,
                    style: AppTypography.headlineLgMobile.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                ),
              )
            else
              Text(
                title,
                style: AppTypography.headlineMd.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),

            if (!isMobile) const Spacer(),

            if (onSearchPressed != null)
              IconButton(
                onPressed: onSearchPressed,
                icon: Icon(
                  Icons.search,
                  color: colorScheme.onSurfaceVariant,
                ),
                style: IconButton.styleFrom(
                  shape: const CircleBorder(),
                ),
              ),

            if (actions != null) ...actions!,
          ],
        ),
      ),
    );
  }
}
