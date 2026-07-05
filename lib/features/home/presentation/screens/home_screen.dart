import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/ghost_outline_container.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../../shared/widgets/file_card.dart';
import '../../../../shared/widgets/animated_scale_button.dart';

/// Home Dashboard matching Stitch design.
/// Features greeting, Quick Capture bento card, calendar widget,
/// and recent files horizontal carousel.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
                        'Good Morning,',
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

          // ─── Recent Files ───
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: margin),
              child: SectionHeader(
                title: 'Recent Files',
                actionLabel: 'View All',
                onAction: () => context.go(AppRoutes.recentFiles),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(
              height: AppConstants.fileCardHeight,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: margin),
                physics: const BouncingScrollPhysics(),
                children: [
                  FileCard(
                    title: 'Novel Chapter 4',
                    subtitle:
                        'The protagonist finally reaches the edge of the known city, looking out...',
                    icon: Icons.description,
                    iconColor: colorScheme.secondary,
                    timestamp: '2 hrs ago',
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  FileCard(
                    title: 'Character Sketches',
                    subtitle: 'Visual character development sketches',
                    icon: Icons.draw,
                    iconColor: colorScheme.primary,
                    timestamp: 'Yesterday',
                  ),
                  const SizedBox(width: AppSpacing.lg),
                  FileCard(
                    title: 'Meeting Notes: Q4',
                    subtitle:
                        '- Discuss timeline for release\n- Budget allocation review',
                    icon: Icons.article,
                    iconColor: colorScheme.secondary,
                    timestamp: 'Oct 20',
                  ),
                  const SizedBox(width: AppSpacing.lg),
                ],
              ),
            ),
          ),

          // Bottom padding for mobile nav
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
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
                'Oct 24',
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
