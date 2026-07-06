import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/search_input.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../../shared/widgets/tag_chip.dart';
import '../../../home/providers/home_providers.dart';
import '../../../notebooks/providers/notebook_providers.dart';

/// Tag manager screen with tag list, colors, statistics, and search.
class TagManagerScreen extends ConsumerStatefulWidget {
  const TagManagerScreen({super.key});

  @override
  ConsumerState<TagManagerScreen> createState() => _TagManagerScreenState();
}

class _TagManagerScreenState extends ConsumerState<TagManagerScreen> {
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final margin = ResponsiveUtils.horizontalMargin(context);
    final tags = ref.watch(tagsProvider);
    final allNotes = ref.watch(allNotesProvider);

    // Filter tags by search
    final filtered = _searchQuery.isEmpty
        ? tags
        : tags
            .where(
              (t) => t.label.toLowerCase().contains(
                    _searchQuery.toLowerCase(),
                  ),
            )
            .toList();

    // Count notes per tag
    int noteCountForTag(String tagId) {
      return allNotes.where((n) => n.tags.contains(tagId)).length;
    }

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
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.sell_outlined,
                            color: colorScheme.primary,
                            size: 28,
                          ),
                          const SizedBox(width: AppSpacing.sm),
                          Text(
                            'Tags',
                            style: AppTypography.headlineXl.copyWith(
                              color: colorScheme.onSurface,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.xs,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.primaryContainer,
                          borderRadius: BorderRadius.circular(100),
                        ),
                        child: Text(
                          '${tags.length} tags',
                          style: AppTypography.labelMd.copyWith(
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  SearchInput(
                    hintText: 'Search tags...',
                    onChanged: (v) => setState(() => _searchQuery = v),
                  ),
                ],
              ),
            ),
          ),

          // ─── Tag Cloud ───
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin, AppSpacing.lg, margin, AppSpacing.lg,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SectionHeader(title: 'All Tags'),
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: filtered
                        .map(
                          (tag) => TagChip(
                            label: tag.label,
                            color: Color(tag.color),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
          ),

          // ─── Tag Statistics ───
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin, 0, margin, AppSpacing.md,
              ),
              child: const SectionHeader(title: 'Tag Statistics'),
            ),
          ),

          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: margin),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final tag = filtered[index];
                  final count = noteCountForTag(tag.id);
                  return Padding(
                    padding: const EdgeInsets.only(
                      bottom: AppSpacing.sm,
                    ),
                    child: _TagStatTile(
                      label: tag.label,
                      color: Color(tag.color),
                      noteCount: count,
                      totalNotes: allNotes.length,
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

class _TagStatTile extends StatefulWidget {
  const _TagStatTile({
    required this.label,
    required this.color,
    required this.noteCount,
    required this.totalNotes,
    required this.colorScheme,
  });

  final String label;
  final Color color;
  final int noteCount;
  final int totalNotes;
  final ColorScheme colorScheme;

  @override
  State<_TagStatTile> createState() => _TagStatTileState();
}

class _TagStatTileState extends State<_TagStatTile> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final cs = widget.colorScheme;
    final pct = widget.totalNotes > 0
        ? widget.noteCount / widget.totalNotes
        : 0.0;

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
            // Color dot
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: widget.color,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: AppSpacing.md),

            // Label
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.label,
                    style: AppTypography.labelMd.copyWith(
                      color: cs.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Usage bar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: LinearProgressIndicator(
                      value: pct,
                      minHeight: 4,
                      backgroundColor: cs.surfaceContainerHigh,
                      color: widget.color,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.md),

            // Count
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${widget.noteCount}',
                  style: AppTypography.headlineMd.copyWith(
                    color: cs.onSurface,
                  ),
                ),
                Text(
                  widget.noteCount == 1 ? 'note' : 'notes',
                  style: AppTypography.labelSm.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
