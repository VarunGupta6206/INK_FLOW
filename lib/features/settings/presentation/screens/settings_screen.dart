import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../../shared/widgets/settings_tile.dart';

/// Premium settings screen with grouped sections.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final margin = ResponsiveUtils.horizontalMargin(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ─── Header ───
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin, AppSpacing.xl, margin, AppSpacing.lg,
              ),
              child: Text(
                'Settings',
                style: AppTypography.headlineXl.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: margin),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ─── Appearance ───
                      const SectionHeader(title: 'Appearance'),
                      SettingsTile(
                        icon: Icons.palette_outlined,
                        title: 'Theme',
                        subtitle: 'Light, dark, or system',
                        onTap: () => context.go(AppRoutes.themeManager),
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          size: 14,
                          color: colorScheme.outlineVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SettingsTile(
                        icon: Icons.text_fields,
                        title: 'Typography',
                        subtitle: 'Font size and line spacing',
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          size: 14,
                          color: colorScheme.outlineVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // ─── Notebooks ───
                      const SectionHeader(title: 'Notebooks'),
                      SettingsTile(
                        icon: Icons.menu_book_outlined,
                        title: 'Default Notebook',
                        subtitle: 'Personal',
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          size: 14,
                          color: colorScheme.outlineVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SettingsTile(
                        icon: Icons.grid_view_rounded,
                        title: 'Default View',
                        subtitle: 'Grid',
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          size: 14,
                          color: colorScheme.outlineVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // ─── Data ───
                      const SectionHeader(title: 'Data'),
                      SettingsTile(
                        icon: Icons.file_upload_outlined,
                        title: 'Export',
                        subtitle: 'Export notebooks and notes',
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          size: 14,
                          color: colorScheme.outlineVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SettingsTile(
                        icon: Icons.file_download_outlined,
                        title: 'Import',
                        subtitle: 'Import from files',
                        trailing: Icon(
                          Icons.arrow_forward_ios,
                          size: 14,
                          color: colorScheme.outlineVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SettingsTile(
                        icon: Icons.storage_outlined,
                        title: 'Storage',
                        subtitle: '24.3 MB used',
                        trailing: _StorageIndicator(
                          colorScheme: colorScheme,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // ─── Apple Pencil ───
                      const SectionHeader(title: 'Apple Pencil'),
                      SettingsTile(
                        icon: Icons.edit_outlined,
                        title: 'Pencil Settings',
                        subtitle: 'Coming in a future update',
                        iconColor: colorScheme.outlineVariant,
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.surfaceContainerHigh,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'Soon',
                            style: AppTypography.labelSm.copyWith(
                              color: colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // ─── About ───
                      const SectionHeader(title: 'About'),
                      const SettingsTile(
                        icon: Icons.info_outline,
                        title: 'About InkFlow',
                        subtitle: 'Version 1.0.0-alpha',
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SettingsTile(
                        icon: Icons.privacy_tip_outlined,
                        title: 'Privacy Policy',
                        trailing: Icon(
                          Icons.open_in_new,
                          size: 16,
                          color: colorScheme.outlineVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      SettingsTile(
                        icon: Icons.help_outline,
                        title: 'Help & Support',
                        trailing: Icon(
                          Icons.open_in_new,
                          size: 16,
                          color: colorScheme.outlineVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // ─── Experimental ───
                      const SectionHeader(title: 'Experimental'),
                      Opacity(
                        opacity: 0.5,
                        child: SettingsTile(
                          icon: Icons.science_outlined,
                          title: 'Experimental Features',
                          subtitle: 'No experiments available',
                          iconColor: colorScheme.outlineVariant,
                        ),
                      ),

                      const SizedBox(height: 120),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StorageIndicator extends StatelessWidget {
  const _StorageIndicator({required this.colorScheme});

  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 60,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(2),
            child: LinearProgressIndicator(
              value: 0.12,
              minHeight: 4,
              backgroundColor: colorScheme.surfaceContainerHigh,
              color: colorScheme.primary,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '12%',
            style: AppTypography.labelSm.copyWith(
              color: colorScheme.onSurfaceVariant,
              fontSize: 10,
            ),
          ),
        ],
      ),
    );
  }
}
