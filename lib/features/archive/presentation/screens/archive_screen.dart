import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/filter_chip_bar.dart';

/// Archive screen showing archived notes and notebooks with restore action.
class ArchiveScreen extends ConsumerStatefulWidget {
  const ArchiveScreen({super.key});

  @override
  ConsumerState<ArchiveScreen> createState() => _ArchiveScreenState();
}

class _ArchiveScreenState extends ConsumerState<ArchiveScreen> {
  int _selectedFilter = 0;
  final List<_ArchivedItem> _archivedItems = _mockArchive.toList();

  void _restoreItem(int index) {
    setState(() {
      _archivedItems.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final margin = ResponsiveUtils.horizontalMargin(context);

    final filtered = _selectedFilter == 0
        ? _archivedItems
        : _archivedItems
            .where((item) =>
                _selectedFilter == 1
                    ? item.type == _ArchivedType.note
                    : item.type == _ArchivedType.notebook)
            .toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ─── Header ───
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin, AppSpacing.xl, margin, AppSpacing.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.archive_outlined,
                        color: colorScheme.onSurfaceVariant,
                        size: 28,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        'Archive',
                        style: AppTypography.headlineXl.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    '${_archivedItems.length} items archived',
                    style: AppTypography.bodyMd.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  FilterChipBar(
                    labels: const ['All', 'Notes', 'Notebooks'],
                    icons: const [
                      Icons.all_inclusive,
                      Icons.notes,
                      Icons.menu_book,
                    ],
                    selectedIndex: _selectedFilter,
                    onSelected: (i) =>
                        setState(() => _selectedFilter = i),
                  ),
                ],
              ),
            ),
          ),

          // ─── Empty state ───
          if (filtered.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyState(
                icon: Icons.archive_outlined,
                title: 'Archive is empty',
                subtitle: 'Archived notes and notebooks will appear here.',
              ),
            ),

          // ─── Items list ───
          if (filtered.isNotEmpty)
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: margin),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = filtered[index];
                    final itemIndex = _archivedItems.indexOf(item);
                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.sm,
                      ),
                      child: _ArchiveListItem(
                        item: item,
                        onRestore: () => _restoreItem(itemIndex),
                        colorScheme: colorScheme,
                      ),
                    );
                  },
                  childCount: filtered.length,
                ),
              ),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

enum _ArchivedType { note, notebook }

class _ArchivedItem {
  const _ArchivedItem({
    required this.title,
    required this.subtitle,
    required this.type,
    required this.archivedDate,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final _ArchivedType type;
  final DateTime archivedDate;
  final IconData icon;
}

class _ArchiveListItem extends StatefulWidget {
  const _ArchiveListItem({
    required this.item,
    required this.onRestore,
    required this.colorScheme,
  });

  final _ArchivedItem item;
  final VoidCallback onRestore;
  final ColorScheme colorScheme;

  @override
  State<_ArchiveListItem> createState() => _ArchiveListItemState();
}

class _ArchiveListItemState extends State<_ArchiveListItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final cs = widget.colorScheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: AppConstants.durationFast,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: _isHovered
              ? cs.surfaceContainerLow
              : cs.surfaceContainerLowest,
          border: Border.all(color: cs.outlineVariant),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Icon(
              widget.item.icon,
              size: 22,
              color: cs.onSurfaceVariant,
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.item.title,
                    style: AppTypography.labelMd.copyWith(
                      color: cs.onSurface,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${widget.item.subtitle} • Archived ${DateFormat.MMMd().format(widget.item.archivedDate)}',
                    style: AppTypography.labelSm.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            AnimatedOpacity(
              opacity: _isHovered ? 1.0 : 0.6,
              duration: AppConstants.durationFast,
              child: TextButton.icon(
                onPressed: widget.onRestore,
                icon: const Icon(Icons.unarchive_outlined, size: 16),
                label: const Text('Restore'),
                style: TextButton.styleFrom(
                  foregroundColor: cs.primary,
                  textStyle: AppTypography.labelMd,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final _mockArchive = [
  _ArchivedItem(
    title: 'Old brainstorm session',
    subtitle: 'Notes',
    type: _ArchivedType.note,
    archivedDate: DateTime(2026, 6, 15),
    icon: Icons.description_outlined,
  ),
  _ArchivedItem(
    title: 'Q1 Planning Notes',
    subtitle: '12 pages',
    type: _ArchivedType.notebook,
    archivedDate: DateTime(2026, 5, 28),
    icon: Icons.menu_book_outlined,
  ),
  _ArchivedItem(
    title: 'Book club — January',
    subtitle: 'Notes',
    type: _ArchivedType.note,
    archivedDate: DateTime(2026, 5, 10),
    icon: Icons.description_outlined,
  ),
  _ArchivedItem(
    title: 'Unused templates',
    subtitle: '3 pages',
    type: _ArchivedType.notebook,
    archivedDate: DateTime(2026, 4, 22),
    icon: Icons.menu_book_outlined,
  ),
];
