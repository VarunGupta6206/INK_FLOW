import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/section_header.dart';

/// Theme manager screen with Light/Dark/System preview cards and accent color.
class ThemeManagerScreen extends StatefulWidget {
  const ThemeManagerScreen({super.key});

  @override
  State<ThemeManagerScreen> createState() => _ThemeManagerScreenState();
}

class _ThemeManagerScreenState extends State<ThemeManagerScreen> {
  int _selectedTheme = 2; // 0=Light, 1=Dark, 2=System

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final margin = ResponsiveUtils.horizontalMargin(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin, AppSpacing.xl, margin, AppSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Theme',
                    style: AppTypography.headlineXl.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Personalize how InkFlow looks and feels.',
                    style: AppTypography.bodyMd.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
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
                      const SectionHeader(title: 'Appearance'),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final cardWidth =
                              (constraints.maxWidth - AppSpacing.md * 2) / 3;
                          return Row(
                            children: [
                              SizedBox(
                                width: cardWidth,
                                child: _ThemePreviewCard(
                                  label: 'Light',
                                  icon: Icons.wb_sunny_outlined,
                                  isSelected: _selectedTheme == 0,
                                  onTap: () => setState(() => _selectedTheme = 0),
                                  previewBg: AppColors.surface,
                                  previewFg: AppColors.onSurface,
                                  previewAccent: AppColors.primary,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              SizedBox(
                                width: cardWidth,
                                child: _ThemePreviewCard(
                                  label: 'Dark',
                                  icon: Icons.dark_mode_outlined,
                                  isSelected: _selectedTheme == 1,
                                  onTap: () => setState(() => _selectedTheme = 1),
                                  previewBg: AppColors.darkSurface,
                                  previewFg: AppColors.darkOnSurface,
                                  previewAccent: AppColors.darkPrimary,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              SizedBox(
                                width: cardWidth,
                                child: _ThemePreviewCard(
                                  label: 'System',
                                  icon: Icons.settings_brightness_outlined,
                                  isSelected: _selectedTheme == 2,
                                  onTap: () => setState(() => _selectedTheme = 2),
                                  previewBg: context.isDarkMode
                                      ? AppColors.darkSurface
                                      : AppColors.surface,
                                  previewFg: context.isDarkMode
                                      ? AppColors.darkOnSurface
                                      : AppColors.onSurface,
                                  previewAccent: context.isDarkMode
                                      ? AppColors.darkPrimary
                                      : AppColors.primary,
                                ),
                              ),
                            ],
                          );
                        },
                      ),

                      const SizedBox(height: AppSpacing.xl),

                      // ─── Accent Color ───
                      const SectionHeader(title: 'Accent Color'),
                      Text(
                        'Custom accent colors will be available in a future update.',
                        style: AppTypography.bodyMd.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Opacity(
                        opacity: 0.5,
                        child: Row(
                          children: [
                            _AccentSwatch(
                              color: AppColors.primary,
                              isSelected: true,
                              colorScheme: colorScheme,
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            _AccentSwatch(
                              color: const Color(0xFF8B5E3C),
                              colorScheme: colorScheme,
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            _AccentSwatch(
                              color: const Color(0xFF4A6741),
                              colorScheme: colorScheme,
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            _AccentSwatch(
                              color: const Color(0xFF6B4C8A),
                              colorScheme: colorScheme,
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            _AccentSwatch(
                              color: const Color(0xFF8A4C4C),
                              colorScheme: colorScheme,
                            ),
                          ],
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

/// A theme preview card showing a mini mockup of the app in that theme.
class _ThemePreviewCard extends StatefulWidget {
  const _ThemePreviewCard({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.onTap,
    required this.previewBg,
    required this.previewFg,
    required this.previewAccent,
  });

  final String label;
  final IconData icon;
  final bool isSelected;
  final VoidCallback onTap;
  final Color previewBg;
  final Color previewFg;
  final Color previewAccent;

  @override
  State<_ThemePreviewCard> createState() => _ThemePreviewCardState();
}

class _ThemePreviewCardState extends State<_ThemePreviewCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: AppConstants.durationMedium,
          curve: AppConstants.springCurve,
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLowest,
            border: Border.all(
              color: widget.isSelected
                  ? colorScheme.primary
                  : colorScheme.outlineVariant,
              width: widget.isSelected ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              // Preview mockup
              Container(
                height: 100,
                color: widget.previewBg,
                padding: const EdgeInsets.all(AppSpacing.sm),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Mini sidebar indicator
                    Row(
                      children: [
                        Container(
                          width: 4,
                          height: 16,
                          decoration: BoxDecoration(
                            color: widget.previewAccent,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Container(
                            height: 8,
                            decoration: BoxDecoration(
                              color: widget.previewFg.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Container(
                      height: 6,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: widget.previewFg.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      height: 6,
                      width: 40,
                      decoration: BoxDecoration(
                        color: widget.previewFg.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const Spacer(),
                    Row(
                      children: List.generate(
                        3,
                        (i) => Expanded(
                          child: Container(
                            margin: EdgeInsets.only(
                              right: i < 2 ? 4 : 0,
                            ),
                            height: 20,
                            decoration: BoxDecoration(
                              color: widget.previewFg.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(3),
                              border: Border.all(
                                color: widget.previewFg.withValues(alpha: 0.1),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Label
              AnimatedContainer(
                duration: AppConstants.durationFast,
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
                color: _isHovered
                    ? colorScheme.surfaceContainerLow
                    : colorScheme.surfaceContainerLowest,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      widget.icon,
                      size: 16,
                      color: widget.isSelected
                          ? colorScheme.primary
                          : colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      widget.label,
                      style: AppTypography.labelMd.copyWith(
                        color: widget.isSelected
                            ? colorScheme.primary
                            : colorScheme.onSurface,
                        fontWeight: widget.isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccentSwatch extends StatelessWidget {
  const _AccentSwatch({
    required this.color,
    this.isSelected = false,
    required this.colorScheme,
  });

  final Color color;
  final bool isSelected;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: isSelected
            ? Border.all(color: colorScheme.onSurface, width: 2)
            : null,
        boxShadow: isSelected
            ? [
                BoxShadow(
                  color: color.withValues(alpha: 0.4),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: isSelected
          ? Icon(Icons.check, size: 16, color: colorScheme.onPrimary)
          : null,
    );
  }
}
