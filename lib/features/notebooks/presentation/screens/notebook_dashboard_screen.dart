import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/router/app_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/notebook_card.dart';
import '../../domain/notebook.dart';
import '../../providers/notebook_providers.dart';
import '../../widgets/notebook_folder_chips.dart';
import '../../widgets/notebook_list_tile.dart';
import '../../widgets/notebook_sort_menu.dart';

/// Notebook Dashboard with sorting, filtering, grid/list toggle,
/// and provider-backed data. Responsive layout.
class NotebookDashboardScreen extends ConsumerWidget {
  const NotebookDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = context.colorScheme;
    final margin = ResponsiveUtils.horizontalMargin(context);
    final columns = ResponsiveUtils.notebookGridColumns(context);

    final notebooks = ref.watch(filteredNotebooksProvider);
    final folders = ref.watch(foldersProvider);
    final currentSort = ref.watch(notebookSortProvider);
    final viewMode = ref.watch(notebookViewModeProvider);
    final selectedFolder = ref.watch(notebookFolderFilterProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ─── Header ───
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin, AppSpacing.lg, margin, AppSpacing.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Notebooks',
                        style: AppTypography.headlineXl.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                      Row(
                        children: [
                          // Grid / List toggle
                          IconButton(
                            onPressed: () {
                              ref
                                  .read(notebookViewModeProvider.notifier)
                                  .state = viewMode == NotebookViewMode.grid
                                      ? NotebookViewMode.list
                                      : NotebookViewMode.grid;
                            },
                            icon: Icon(
                              viewMode == NotebookViewMode.grid
                                  ? Icons.view_list_rounded
                                  : Icons.grid_view_rounded,
                              color: colorScheme.onSurfaceVariant,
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
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // ─── Folder chips + sort ───
                  Row(
                    children: [
                      Expanded(
                        child: NotebookFolderChips(
                          folders: folders,
                          selectedFolderId: selectedFolder,
                          onSelected: (folderId) {
                            ref
                                .read(notebookFolderFilterProvider.notifier)
                                .state = folderId;
                          },
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      NotebookSortMenu(
                        currentSort: currentSort,
                        onSelected: (sort) {
                          ref.read(notebookSortProvider.notifier).state = sort;
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // ─── Empty state ───
          if (notebooks.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyState(
                icon: Icons.menu_book_outlined,
                title: 'No notebooks yet',
                subtitle: 'Create your first notebook to get started.',
              ),
            ),

          // ─── Grid View ───
          if (notebooks.isNotEmpty &&
              viewMode == NotebookViewMode.grid)
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: margin),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    if (index < notebooks.length) {
                      final nb = notebooks[index];
                      return NotebookCard(
                        id: nb.id,
                        title: nb.title,
                        subtitle:
                            '${nb.pageCount} pages • ${DateFormat.MMMd().format(nb.lastModified)}',
                        spineColor: nb.spineColor,
                        onTap: () => context.go('/notebooks/${nb.id}'),
                      );
                    }
                    // "New Notebook" card
                    return _NewNotebookCard();
                  },
                  childCount: notebooks.length + 1,
                ),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  mainAxisSpacing: AppSpacing.gutter,
                  crossAxisSpacing: AppSpacing.gutter,
                  childAspectRatio: 0.75,
                ),
              ),
            ),

          // ─── List View ───
          if (notebooks.isNotEmpty &&
              viewMode == NotebookViewMode.list)
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: margin),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final nb = notebooks[index];
                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.sm,
                      ),
                      child: NotebookListTile(
                        notebook: nb,
                        onTap: () => context.go('/notebooks/${nb.id}'),
                      ),
                    );
                  },
                  childCount: notebooks.length,
                ),
              ),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: const Icon(Icons.add),
      ),
    );
  }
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
              Expanded(
                flex: 3,
                child: AnimatedContainer(
                  duration: AppConstants.durationMedium,
                  color: _isHovered
                      ? colorScheme.surfaceContainerHighest
                      : colorScheme.surfaceContainerHigh,
                  child: Center(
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
