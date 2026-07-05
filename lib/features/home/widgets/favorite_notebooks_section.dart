import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/section_header.dart';
import '../../notebooks/providers/notebook_providers.dart';

/// Horizontal row of favorite notebook mini-cards for the home dashboard.
class FavoriteNotebooksSection extends ConsumerWidget {
  const FavoriteNotebooksSection({super.key, required this.margin});

  final double margin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoriteNotebooksProvider);
    final colorScheme = context.colorScheme;

    if (favorites.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: margin),
          child: const SectionHeader(
            title: 'Favorite Notebooks',
            actionLabel: 'View All',
          ),
        ),
        SizedBox(
          height: 120,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: margin),
            physics: const BouncingScrollPhysics(),
            itemCount: favorites.length,
            separatorBuilder: (_, __) =>
                const SizedBox(width: AppSpacing.md),
            itemBuilder: (context, index) {
              final nb = favorites[index];
              return _FavoriteNotebookChip(
                title: nb.title,
                icon: nb.coverIcon,
                spineColor: nb.spineColor,
                pageCount: nb.pageCount,
                colorScheme: colorScheme,
              );
            },
          ),
        ),
      ],
    );
  }
}

class _FavoriteNotebookChip extends StatefulWidget {
  const _FavoriteNotebookChip({
    required this.title,
    required this.icon,
    required this.spineColor,
    required this.pageCount,
    required this.colorScheme,
  });

  final String title;
  final IconData icon;
  final Color spineColor;
  final int pageCount;
  final ColorScheme colorScheme;

  @override
  State<_FavoriteNotebookChip> createState() => _FavoriteNotebookChipState();
}

class _FavoriteNotebookChipState extends State<_FavoriteNotebookChip> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final cs = widget.colorScheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: AppConstants.durationMedium,
        curve: AppConstants.springCurve,
        width: 160,
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: _isHovered
              ? cs.surfaceContainerLow
              : cs.surfaceContainerLowest,
          border: Border.all(color: cs.outlineVariant),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 6,
                  height: 28,
                  decoration: BoxDecoration(
                    color: widget.spineColor,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                Icon(widget.icon, size: 20, color: cs.onSurfaceVariant),
                const Spacer(),
                Icon(Icons.star_rounded, size: 16, color: cs.secondary),
              ],
            ),
            const Spacer(),
            Text(
              widget.title,
              style: AppTypography.labelMd.copyWith(
                color: cs.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              '${widget.pageCount} pages',
              style: AppTypography.labelSm.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
