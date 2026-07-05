import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/notebook_card.dart';
import '../../../../shared/widgets/section_header.dart';

/// Favorites screen showing favorited notebooks and notes.
class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final margin = ResponsiveUtils.horizontalMargin(context);
    final columns = ResponsiveUtils.notebookGridColumns(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin,
                AppSpacing.xl,
                margin,
                AppSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.star, color: colorScheme.secondary, size: 28),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        'Favorites',
                        style: AppTypography.headlineXl.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    '3 notebooks • 5 notes',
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
              child: const SectionHeader(
                title: 'Notebooks',
                actionLabel: 'View All',
              ),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: margin),
            sliver: SliverGrid(
              delegate: SliverChildListDelegate([
                const NotebookCard(
                  id: 'fav-1',
                  title: 'Project Alpha',
                  subtitle: 'Updated 2h ago • 42 pages',
                  spineColor: AppColors.primary,
                ),
                const NotebookCard(
                  id: 'fav-2',
                  title: 'Daily Reflections',
                  subtitle: 'Updated yesterday • 128 pages',
                  spineColor: AppColors.secondary,
                ),
                const NotebookCard(
                  id: 'fav-3',
                  title: 'Design Ideas',
                  subtitle: 'Updated Oct 12 • 15 pages',
                  spineColor: AppColors.tertiary,
                ),
              ]),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisSpacing: AppSpacing.gutter,
                crossAxisSpacing: AppSpacing.gutter,
                childAspectRatio: 0.75,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}
