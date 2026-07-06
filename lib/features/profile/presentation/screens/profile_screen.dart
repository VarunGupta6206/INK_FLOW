import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/ghost_outline_container.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../notebooks/providers/notebook_providers.dart';

/// Modern profile screen with avatar, stats, achievements, and recent activity.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = context.colorScheme;
    final margin = ResponsiveUtils.horizontalMargin(context);
    final notebooks = ref.watch(allNotebooksProvider);
    final notes = ref.watch(allNotesProvider);
    final favorites = ref.watch(favoriteNotebooksProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: margin),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: Column(
                    children: [
                      const SizedBox(height: AppSpacing.xl),

                      // ─── Avatar + Name ───
                      Container(
                        width: AppConstants.profileAvatarSize,
                        height: AppConstants.profileAvatarSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: colorScheme.primaryContainer,
                          border: Border.all(
                            color: colorScheme.outlineVariant,
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: Text(
                            'W',
                            style: AppTypography.headlineXl.copyWith(
                              color: colorScheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        'Writer',
                        style: AppTypography.headlineXl.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'writer@inkflow.app',
                        style: AppTypography.bodyMd.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // ─── Statistics ───
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: SectionHeader(title: 'Statistics'),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: _StatCard(
                              icon: Icons.menu_book_outlined,
                              value: '${notebooks.length}',
                              label: 'Notebooks',
                              colorScheme: colorScheme,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: _StatCard(
                              icon: Icons.notes_outlined,
                              value: '${notes.length}',
                              label: 'Notes',
                              colorScheme: colorScheme,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: _StatCard(
                              icon: Icons.star_outline_rounded,
                              value: '${favorites.length}',
                              label: 'Favorites',
                              colorScheme: colorScheme,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // ─── Storage ───
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: SectionHeader(title: 'Storage'),
                      ),
                      GhostOutlineContainer(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '24.3 MB used',
                                  style: AppTypography.labelMd.copyWith(
                                    color: colorScheme.onSurface,
                                  ),
                                ),
                                Text(
                                  'of 200 MB',
                                  style: AppTypography.labelSm.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.md),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: LinearProgressIndicator(
                                value: 0.12,
                                minHeight: 8,
                                backgroundColor:
                                    colorScheme.surfaceContainerHigh,
                                color: colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.md),
                            Row(
                              children: [
                                _StorageItem(
                                  label: 'Notebooks',
                                  size: '18.1 MB',
                                  color: colorScheme.primary,
                                ),
                                const SizedBox(width: AppSpacing.lg),
                                _StorageItem(
                                  label: 'PDFs',
                                  size: '4.8 MB',
                                  color: colorScheme.secondary,
                                ),
                                const SizedBox(width: AppSpacing.lg),
                                _StorageItem(
                                  label: 'Other',
                                  size: '1.4 MB',
                                  color: colorScheme.tertiary,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // ─── Achievements ───
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: SectionHeader(title: 'Achievements'),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: _AchievementCard(
                              icon: Icons.edit_note,
                              title: 'First Note',
                              subtitle: 'Created your first note',
                              isUnlocked: true,
                              colorScheme: colorScheme,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: _AchievementCard(
                              icon: Icons.local_fire_department_outlined,
                              title: '7-Day Streak',
                              subtitle: 'Write for 7 days in a row',
                              isUnlocked: false,
                              colorScheme: colorScheme,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: _AchievementCard(
                              icon: Icons.auto_awesome_outlined,
                              title: 'Power User',
                              subtitle: '50+ notes created',
                              isUnlocked: false,
                              colorScheme: colorScheme,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.xl),

                      // ─── Recent Activity ───
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: SectionHeader(title: 'Recent Activity'),
                      ),
                      ..._buildRecentActivity(colorScheme),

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

  List<Widget> _buildRecentActivity(ColorScheme colorScheme) {
    const activities = [
      ('Edited "Standup notes — July 5"', 'Today, 9:30 AM', Icons.edit_outlined),
      ('Created notebook "Project Alpha"', 'Yesterday', Icons.add_circle_outline),
      ('Starred "Morning pages"', '2 days ago', Icons.star_outline),
      ('Imported "Q3 Planning Deck.pdf"', '3 days ago', Icons.picture_as_pdf_outlined),
    ];

    return activities.map((a) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLowest,
            border: Border.all(color: colorScheme.outlineVariant),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Icon(a.$3, size: 20, color: colorScheme.onSurfaceVariant),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  a.$1,
                  style: AppTypography.labelMd.copyWith(
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
              Text(
                a.$2,
                style: AppTypography.labelSm.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      );
    }).toList();
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.colorScheme,
  });

  final IconData icon;
  final String value;
  final String label;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return GhostOutlineContainer(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        children: [
          Icon(icon, size: 24, color: colorScheme.primary),
          const SizedBox(height: AppSpacing.sm),
          Text(
            value,
            style: AppTypography.headlineMd.copyWith(
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppTypography.labelSm.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}

class _StorageItem extends StatelessWidget {
  const _StorageItem({
    required this.label,
    required this.size,
    required this.color,
  });

  final String label;
  final String size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: AppSpacing.xs),
        Text(
          '$label $size',
          style: AppTypography.labelSm.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _AchievementCard extends StatelessWidget {
  const _AchievementCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isUnlocked,
    required this.colorScheme,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool isUnlocked;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isUnlocked ? 1.0 : 0.45,
      child: GhostOutlineContainer(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            Icon(
              icon,
              size: 28,
              color: isUnlocked
                  ? colorScheme.secondary
                  : colorScheme.outlineVariant,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              title,
              style: AppTypography.labelMd.copyWith(
                color: colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: AppTypography.labelSm.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
