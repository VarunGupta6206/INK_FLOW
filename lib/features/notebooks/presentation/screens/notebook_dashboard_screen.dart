import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/notebook_card.dart';

/// Notebook Dashboard with responsive grid of notebook cards.
class NotebookDashboardScreen extends StatelessWidget {
  const NotebookDashboardScreen({super.key});

  static const _mockNotebooks = [
    _NotebookData(
      id: '1',
      title: 'Project Alpha',
      subtitle: 'Updated 2h ago • 42 pages',
      spineColor: AppColors.primary,
    ),
    _NotebookData(
      id: '2',
      title: 'Daily Reflections',
      subtitle: 'Updated yesterday • 128 pages',
      spineColor: AppColors.secondary,
    ),
    _NotebookData(
      id: '3',
      title: 'Design Ideas',
      subtitle: 'Updated Oct 12 • 15 pages',
      spineColor: AppColors.tertiary,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final margin = ResponsiveUtils.horizontalMargin(context);
    final columns = ResponsiveUtils.notebookGridColumns(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ─── Header ───
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin,
                AppSpacing.lg,
                margin,
                AppSpacing.lg,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'All Notebooks',
                    style: AppTypography.headlineMd.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  IconButton(
                    onPressed: () => context.go(AppRoutes.search),
                    icon: Icon(
                      Icons.search,
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ─── Notebook Grid ───
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: margin),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate((context, index) {
                if (index < _mockNotebooks.length) {
                  final notebook = _mockNotebooks[index];
                  return NotebookCard(
                    id: notebook.id,
                    title: notebook.title,
                    subtitle: notebook.subtitle,
                    spineColor: notebook.spineColor,
                    onTap: () => context.go('/notebooks/${notebook.id}'),
                  );
                }
                // New Notebook card
                return _NewNotebookCard();
              }, childCount: _mockNotebooks.length + 1),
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

class _NotebookData {
  const _NotebookData({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.spineColor,
  });

  final String id;
  final String title;
  final String subtitle;
  final Color spineColor;
}

/// New Notebook card with + icon.
class _NewNotebookCard extends StatefulWidget {
  @override
  State<_NewNotebookCard> createState() => _NewNotebookCardState();
}

class _NewNotebookCardState extends State<_NewNotebookCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () {},
        child: AnimatedContainer(
          duration: AppConstants.durationMedium,
          curve: AppConstants.springCurve,
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLowest,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: colorScheme.outlineVariant.withValues(alpha: 0.3),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              // Cover area with + icon
              Expanded(
                flex: 3,
                child: AnimatedContainer(
                  duration: AppConstants.durationMedium,
                  color: _isHovered
                      ? colorScheme.surfaceContainerHighest
                      : colorScheme.surfaceContainerHigh,
                  child: Center(
                    child: AnimatedContainer(
                      duration: AppConstants.durationMedium,
                      child: Icon(
                        Icons.add,
                        size: 48,
                        color: _isHovered
                            ? colorScheme.primary
                            : colorScheme.outlineVariant,
                      ),
                    ),
                  ),
                ),
              ),
              // Title
              Expanded(
                flex: 1,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'New Notebook',
                        style: AppTypography.headlineMd.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Start fresh',
                        style: AppTypography.labelSm.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
