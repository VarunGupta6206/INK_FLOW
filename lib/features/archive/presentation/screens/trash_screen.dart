import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/empty_state.dart';

/// Trash screen showing deleted items with restore and permanent delete.
class TrashScreen extends StatefulWidget {
  const TrashScreen({super.key});

  @override
  State<TrashScreen> createState() => _TrashScreenState();
}

class _TrashScreenState extends State<TrashScreen> {
  final List<_TrashItem> _trashItems = _mockTrash.toList();

  void _restoreItem(int index) {
    setState(() {
      _trashItems.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final margin = ResponsiveUtils.horizontalMargin(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin, AppSpacing.xl, margin, AppSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.delete_outline,
                        color: colorScheme.error,
                        size: 28,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        'Trash',
                        style: AppTypography.headlineXl.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Container(
                    padding: const EdgeInsets.all(AppSpacing.md),
                    decoration: BoxDecoration(
                      color: colorScheme.errorContainer.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: colorScheme.error.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 18,
                          color: colorScheme.error,
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            'Items in trash will be permanently deleted after 30 days.',
                            style: AppTypography.bodyMd.copyWith(
                              color: colorScheme.onErrorContainer,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ─── Empty state ───
          if (_trashItems.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyState(
                icon: Icons.delete_outline,
                title: 'Trash is empty',
                subtitle: 'Deleted items will appear here.',
              ),
            ),

          // ─── Items ───
          if (_trashItems.isNotEmpty)
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: margin),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final item = _trashItems[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: _TrashListItem(
                        item: item,
                        onRestore: () => _restoreItem(index),
                        colorScheme: colorScheme,
                      ),
                    );
                  },
                  childCount: _trashItems.length,
                ),
              ),
            ),

          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

class _TrashItem {
  const _TrashItem({
    required this.title,
    required this.subtitle,
    required this.deletedDate,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final DateTime deletedDate;
  final IconData icon;
}

class _TrashListItem extends StatefulWidget {
  const _TrashListItem({
    required this.item,
    required this.onRestore,
    required this.colorScheme,
  });

  final _TrashItem item;
  final VoidCallback onRestore;
  final ColorScheme colorScheme;

  @override
  State<_TrashListItem> createState() => _TrashListItemState();
}

class _TrashListItemState extends State<_TrashListItem> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final cs = widget.colorScheme;
    final daysLeft =
        30 - DateTime.now().difference(widget.item.deletedDate).inDays;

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
            Opacity(
              opacity: 0.5,
              child: Icon(
                widget.item.icon,
                size: 22,
                color: cs.onSurfaceVariant,
              ),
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
                    '${widget.item.subtitle} • ${daysLeft > 0 ? "$daysLeft days left" : "Expiring soon"}',
                    style: AppTypography.labelSm.copyWith(
                      color: daysLeft <= 7
                          ? cs.error
                          : cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            AnimatedOpacity(
              opacity: _isHovered ? 1.0 : 0.5,
              duration: AppConstants.durationFast,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: widget.onRestore,
                    icon: const Icon(Icons.restore, size: 18),
                    tooltip: 'Restore',
                    style: IconButton.styleFrom(
                      foregroundColor: cs.primary,
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.delete_forever, size: 18),
                    tooltip: 'Delete permanently',
                    style: IconButton.styleFrom(
                      foregroundColor: cs.error,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final _mockTrash = [
  _TrashItem(
    title: 'Scratchpad — untitled',
    subtitle: 'Note',
    deletedDate: DateTime(2026, 7, 1),
    icon: Icons.description_outlined,
  ),
  _TrashItem(
    title: 'Test notebook',
    subtitle: 'Notebook',
    deletedDate: DateTime(2026, 6, 20),
    icon: Icons.menu_book_outlined,
  ),
];
