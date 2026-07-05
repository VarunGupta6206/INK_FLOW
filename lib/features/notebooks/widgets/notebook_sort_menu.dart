import 'package:flutter/material.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../domain/notebook.dart';

/// Sort options popup for the notebook dashboard.
class NotebookSortMenu extends StatelessWidget {
  const NotebookSortMenu({
    super.key,
    required this.currentSort,
    required this.onSelected,
  });

  final NotebookSort currentSort;
  final ValueChanged<NotebookSort> onSelected;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return PopupMenuButton<NotebookSort>(
      onSelected: onSelected,
      offset: const Offset(0, 40),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: colorScheme.surfaceContainerLowest,
      itemBuilder: (context) => NotebookSort.values.map((sort) {
        final isSelected = sort == currentSort;
        return PopupMenuItem(
          value: sort,
          child: Row(
            children: [
              Icon(
                _iconFor(sort),
                size: 18,
                color: isSelected
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant,
              ),
              const SizedBox(width: AppSpacing.md),
              Text(
                _labelFor(sort),
                style: AppTypography.labelMd.copyWith(
                  color: isSelected
                      ? colorScheme.primary
                      : colorScheme.onSurface,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
              const Spacer(),
              if (isSelected)
                Icon(Icons.check, size: 18, color: colorScheme.primary),
            ],
          ),
        );
      }).toList(),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          border: Border.all(color: colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.sort, size: 18, color: colorScheme.onSurfaceVariant),
            const SizedBox(width: AppSpacing.sm),
            Text(
              _labelFor(currentSort),
              style: AppTypography.labelMd.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Icon(
              Icons.arrow_drop_down,
              size: 18,
              color: colorScheme.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }

  static String _labelFor(NotebookSort sort) {
    switch (sort) {
      case NotebookSort.recentlyModified:
        return 'Recent';
      case NotebookSort.nameAscending:
        return 'Name';
      case NotebookSort.pageCount:
        return 'Pages';
      case NotebookSort.favorites:
        return 'Favorites';
    }
  }

  static IconData _iconFor(NotebookSort sort) {
    switch (sort) {
      case NotebookSort.recentlyModified:
        return Icons.schedule;
      case NotebookSort.nameAscending:
        return Icons.sort_by_alpha;
      case NotebookSort.pageCount:
        return Icons.library_books_outlined;
      case NotebookSort.favorites:
        return Icons.star_outline;
    }
  }
}
