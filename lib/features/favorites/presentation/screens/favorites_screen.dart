import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/note_list_item.dart';
import '../../../../shared/widgets/notebook_card.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../notebooks/providers/notebook_providers.dart';
import '../../providers/favorites_providers.dart';

/// Favorites screen showing favorited notebooks and notes with grid/list toggle.
class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = context.colorScheme;
    final margin = ResponsiveUtils.horizontalMargin(context);
    final columns = ResponsiveUtils.notebookGridColumns(context);

    final favoriteBooks = ref.watch(favoritedNotebooksListProvider);
    final favoriteNotes = ref.watch(favoriteNotesProvider);
    final viewMode = ref.watch(favoritesViewModeProvider);

    final totalItems = favoriteBooks.length + favoriteNotes.length;
    final isEmpty = totalItems == 0;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ─── Header ───
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin, AppSpacing.xl, margin, AppSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.star_rounded,
                            color: colorScheme.secondary,
                            size: 28,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            'Favorites',
                            style: AppTypography.headlineXl.copyWith(
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                      if (!isEmpty)
                        IconButton(
                          onPressed: () {
                            ref
                                .read(favoritesViewModeProvider.notifier)
                                .state = viewMode == FavoritesViewMode.grid
                                    ? FavoritesViewMode.list
                                    : FavoritesViewMode.grid;
                          },
                          icon: Icon(
                            viewMode == FavoritesViewMode.grid
                                ? Icons.view_list_rounded
                                : Icons.grid_view_rounded,
                            color: colorScheme.onSurfaceVariant,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    '${favoriteBooks.length} notebooks • ${favoriteNotes.length} notes',
                    style: AppTypography.bodyMd.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ─── Empty state ───
          if (isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyState(
                icon: Icons.star_outline_rounded,
                title: 'No favorites yet',
                subtitle:
                    'Star your notebooks and notes to see them here.',
              ),
            ),

          // ─── Notebooks Section ───
          if (favoriteBooks.isNotEmpty) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: margin),
                child: const SectionHeader(title: 'Notebooks'),
              ),
            ),

            if (viewMode == FavoritesViewMode.grid)
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: margin),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final nb = favoriteBooks[index];
                      return NotebookCard(
                        id: nb.id,
                        title: nb.title,
                        subtitle:
                            '${nb.pageCount} pages • ${DateFormat.MMMd().format(nb.lastModified)}',
                        spineColor: nb.spineColor,
                      );
                    },
                    childCount: favoriteBooks.length,
                  ),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: columns,
                    mainAxisSpacing: AppSpacing.gutter,
                    crossAxisSpacing: AppSpacing.gutter,
                    childAspectRatio: 0.75,
                  ),
                ),
              ),

            if (viewMode == FavoritesViewMode.list)
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: margin),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final nb = favoriteBooks[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                        child: _FavoriteNotebookListItem(
                          title: nb.title,
                          subtitle:
                              '${nb.pageCount} pages • ${DateFormat.MMMd().format(nb.lastModified)}',
                          spineColor: nb.spineColor,
                          icon: nb.coverIcon,
                          colorScheme: colorScheme,
                        ),
                      );
                    },
                    childCount: favoriteBooks.length,
                  ),
                ),
              ),

            const SliverToBoxAdapter(
              child: SizedBox(height: AppSpacing.xl),
            ),
          ],

          // ─── Notes Section ───
          if (favoriteNotes.isNotEmpty) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: margin),
                child: const SectionHeader(title: 'Notes'),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: margin),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final note = favoriteNotes[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: NoteListItem(
                        title: note.title,
                        subtitle: note.preview,
                      ),
                    );
                  },
                  childCount: favoriteNotes.length,
                ),
              ),
            ),
          ],

          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

/// Compact list representation of a favorite notebook.
class _FavoriteNotebookListItem extends StatelessWidget {
  const _FavoriteNotebookListItem({
    required this.title,
    required this.subtitle,
    required this.spineColor,
    required this.icon,
    required this.colorScheme,
  });

  final String title;
  final String subtitle;
  final Color spineColor;
  final IconData icon;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        border: Border.all(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 6,
            height: 36,
            decoration: BoxDecoration(
              color: spineColor,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Icon(icon, size: 20, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.bodyLg.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  subtitle,
                  style: AppTypography.labelSm.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            Icons.star_rounded,
            size: 18,
            color: colorScheme.secondary,
          ),
        ],
      ),
    );
  }
}
