import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/animated_scale_button.dart';
import '../../../../shared/widgets/ghost_outline_container.dart';
import '../../widgets/continue_working_section.dart';
import '../../widgets/favorite_notebooks_section.dart';
import '../../widgets/quick_actions_section.dart';
import '../../widgets/recent_pdfs_section.dart';
import '../../widgets/statistics_card.dart';
import '../../widgets/templates_section.dart';

/// Home Dashboard matching Stitch design.
/// Features greeting, Quick Capture bento card, calendar widget,
/// and provider-backed dashboard sections.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = context.colorScheme;
    final margin = ResponsiveUtils.horizontalMargin(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ─── Header ───
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin,
                AppSpacing.xl,
                margin,
                AppSpacing.xl,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _greeting(),
                        style: AppTypography.labelMd.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Writer',
                        style: AppTypography.headlineXl.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                  if (context.isWideScreen)
                    IconButton(
                      onPressed: () => context.go(AppRoutes.search),
                      icon: Icon(
                        Icons.search,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      style: IconButton.styleFrom(
                        shape: const CircleBorder(),
                        side: BorderSide(color: colorScheme.outlineVariant),
                      ),
                    ),
                ],
              ),
            ),
          ),

          // ─── Bento Grid: Quick Capture + Calendar ───
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: margin),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final isWide = constraints.maxWidth > 600;
                  if (isWide) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(flex: 2, child: _QuickCaptureCard()),
                        const SizedBox(width: AppSpacing.lg),
                        Expanded(child: _CalendarWidget()),
                      ],
                    );
                  }
                  return Column(
                    children: [
                      _QuickCaptureCard(),
                      const SizedBox(height: AppSpacing.lg),
                      _CalendarWidget(),
                    ],
                  );
                },
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),

          // ─── Quick Actions ───
          SliverToBoxAdapter(child: QuickActionsSection(margin: margin)),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),

          // ─── Continue Working ───
          SliverToBoxAdapter(
            child: ContinueWorkingSection(margin: margin),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),

          // ─── Favorite Notebooks ───
          SliverToBoxAdapter(
            child: FavoriteNotebooksSection(margin: margin),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),

          // ─── Templates ───
          SliverToBoxAdapter(child: TemplatesSection(margin: margin)),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),

          // ─── Statistics ───
          SliverToBoxAdapter(child: StatisticsCard(margin: margin)),

          const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),

          // ─── Recent PDFs ───
          SliverToBoxAdapter(child: RecentPdfsSection(margin: margin)),

          // Bottom padding for mobile nav
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }

  /// Returns time-appropriate greeting.
  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning,';
    if (hour < 17) return 'Good Afternoon,';
    return 'Good Evening,';
  }
}

/// Quick Capture bento card.
class _QuickCaptureCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return GhostOutlineContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Quick Capture',
                style: AppTypography.headlineMd.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Icon(Icons.edit_note, color: colorScheme.outline),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          TextField(
            maxLines: 4,
            style: AppTypography.bodyLg.copyWith(color: colorScheme.onSurface),
            decoration: InputDecoration(
              hintText: 'Jot down a thought...',
              hintStyle: AppTypography.bodyLg.copyWith(
                color: colorScheme.outlineVariant,
              ),
              border: InputBorder.none,
              contentPadding: EdgeInsets.zero,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Container(
            padding: const EdgeInsets.only(top: AppSpacing.sm),
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: colorScheme.outlineVariant.withValues(alpha: 0.3),
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.mic, size: 20),
                      style: IconButton.styleFrom(
                        foregroundColor: colorScheme.onSurfaceVariant,
                      ),
                    ),
                    IconButton(
                      onPressed: () {},
                      icon: const Icon(Icons.photo_camera, size: 20),
                      style: IconButton.styleFrom(
                        foregroundColor: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                AnimatedScaleButton(
                  onTap: () {},
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.lg,
                      vertical: AppSpacing.sm,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(
                      'Save Note',
                      style: AppTypography.labelMd.copyWith(
                        color: colorScheme.onPrimary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Calendar widget.
class _CalendarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return GhostOutlineContainer(
      backgroundColor: colorScheme.surfaceContainerLow,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'TODAY',
                style: AppTypography.labelMd.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  letterSpacing: 2,
                ),
              ),
              Text(
                _todayFormatted(),
                style: AppTypography.headlineMd.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          _ScheduleItem(
            time: '10:00 AM',
            title: 'Project Review',
            borderColor: colorScheme.secondary,
            iconColor: colorScheme.secondary,
          ),
          const SizedBox(height: AppSpacing.sm),
          Opacity(
            opacity: 0.6,
            child: _ScheduleItem(
              time: '2:30 PM',
              title: 'Drafting Session',
              borderColor: colorScheme.outlineVariant,
              iconColor: colorScheme.outlineVariant,
            ),
          ),
        ],
      ),
    );
  }

  String _todayFormatted() {
    final now = DateTime.now();
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[now.month - 1]} ${now.day}';
  }
}

class _ScheduleItem extends StatelessWidget {
  const _ScheduleItem({
    required this.time,
    required this.title,
    required this.borderColor,
    required this.iconColor,
  });

  final String time;
  final String title;
  final Color borderColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(8),
        border: Border(left: BorderSide(color: borderColor, width: 4)),
      ),
      child: Row(
        children: [
          Icon(Icons.schedule, size: 16, color: iconColor),
          const SizedBox(width: AppSpacing.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                time,
                style: AppTypography.labelSm.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Text(
                title,
                style: AppTypography.bodyMd.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
