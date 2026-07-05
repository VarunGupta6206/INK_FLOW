import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/ghost_outline_container.dart';
import '../../../shared/widgets/note_list_item.dart';
import '../providers/search_providers.dart';

/// Grouped search results list, organized by category.
class SearchResultsList extends ConsumerWidget {
  const SearchResultsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(searchResultsProvider);
    final colorScheme = context.colorScheme;

    if (results.isEmpty) return const SizedBox.shrink();

    // Group by category
    final grouped = <SearchCategory, List<SearchHit>>{};
    for (final hit in results) {
      grouped.putIfAbsent(hit.category, () => []).add(hit);
    }

    final sections = <Widget>[];
    for (final entry in grouped.entries) {
      sections.add(
        _ResultCategorySection(
          category: entry.key,
          hits: entry.value,
          colorScheme: colorScheme,
        ),
      );
      sections.add(const SizedBox(height: AppSpacing.lg));
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: sections,
    );
  }
}

class _ResultCategorySection extends StatelessWidget {
  const _ResultCategorySection({
    required this.category,
    required this.hits,
    required this.colorScheme,
  });

  final SearchCategory category;
  final List<SearchHit> hits;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.only(bottom: AppSpacing.xs),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: colorScheme.outlineVariant),
            ),
          ),
          child: Text(
            _categoryLabel(category),
            style: AppTypography.labelMd.copyWith(
              color: colorScheme.onSurfaceVariant,
              letterSpacing: 2,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (category == SearchCategory.notebooks)
          _NotebookResults(hits: hits, colorScheme: colorScheme),
        if (category == SearchCategory.notes)
          ...hits.map(
            (hit) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: NoteListItem(
                title: hit.title,
                subtitle: hit.subtitle,
              ),
            ),
          ),
        if (category == SearchCategory.pdfs ||
            category == SearchCategory.tags)
          ...hits.map(
            (hit) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: NoteListItem(
                title: hit.title,
                subtitle: hit.subtitle,
              ),
            ),
          ),
      ],
    );
  }

  static String _categoryLabel(SearchCategory cat) {
    switch (cat) {
      case SearchCategory.all:
        return 'ALL';
      case SearchCategory.notebooks:
        return 'NOTEBOOKS';
      case SearchCategory.notes:
        return 'NOTES';
      case SearchCategory.pdfs:
        return 'PDFS';
      case SearchCategory.tags:
        return 'TAGS';
    }
  }
}

class _NotebookResults extends StatelessWidget {
  const _NotebookResults({
    required this.hits,
    required this.colorScheme,
  });

  final List<SearchHit> hits;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isWide = constraints.maxWidth > 500;
        if (isWide) {
          return Wrap(
            spacing: AppSpacing.md,
            runSpacing: AppSpacing.md,
            children: hits
                .map(
                  (hit) => SizedBox(
                    width: (constraints.maxWidth - AppSpacing.md) / 2,
                    child: _NotebookResultCard(
                      hit: hit,
                      colorScheme: colorScheme,
                    ),
                  ),
                )
                .toList(),
          );
        }
        return Column(
          children: hits
              .map(
                (hit) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                  child: _NotebookResultCard(
                    hit: hit,
                    colorScheme: colorScheme,
                  ),
                ),
              )
              .toList(),
        );
      },
    );
  }
}

class _NotebookResultCard extends StatelessWidget {
  const _NotebookResultCard({
    required this.hit,
    required this.colorScheme,
  });

  final SearchHit hit;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return GhostOutlineContainer(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              hit.icon is IconData ? hit.icon as IconData : Icons.book,
              color: Color(hit.iconColor),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  hit.title,
                  style: AppTypography.labelMd.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  hit.subtitle,
                  style: AppTypography.labelSm.copyWith(
                    color: colorScheme.onSurfaceVariant,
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
