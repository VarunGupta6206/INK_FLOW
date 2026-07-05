import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../domain/notebook.dart';

/// List-view representation of a notebook. Shows spine color, icon, name,
/// last modified, page count, and favorite badge.
class NotebookListTile extends StatefulWidget {
  const NotebookListTile({
    super.key,
    required this.notebook,
    this.onTap,
  });

  final Notebook notebook;
  final VoidCallback? onTap;

  @override
  State<NotebookListTile> createState() => _NotebookListTileState();
}

class _NotebookListTileState extends State<NotebookListTile> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final nb = widget.notebook;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(10),
          child: AnimatedContainer(
            duration: AppConstants.durationFast,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm + 2,
            ),
            decoration: BoxDecoration(
              color: _isHovered
                  ? colorScheme.surfaceContainerLow
                  : colorScheme.surfaceContainerLowest,
              border: Border.all(color: colorScheme.outlineVariant),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                // Spine
                Container(
                  width: 6,
                  height: 40,
                  decoration: BoxDecoration(
                    color: nb.spineColor,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),

                // Icon
                Icon(nb.coverIcon, size: 22, color: colorScheme.onSurfaceVariant),
                const SizedBox(width: AppSpacing.md),

                // Title + metadata
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        nb.title,
                        style: AppTypography.bodyLg.copyWith(
                          color: _isHovered
                              ? colorScheme.primary
                              : colorScheme.onSurface,
                          fontWeight: FontWeight.w500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${nb.pageCount} pages • ${DateFormat.MMMd().format(nb.lastModified)}',
                        style: AppTypography.labelSm.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                // Favorite badge
                if (nb.isFavorite)
                  Padding(
                    padding: const EdgeInsets.only(left: AppSpacing.sm),
                    child: Icon(
                      Icons.star_rounded,
                      size: 18,
                      color: colorScheme.secondary,
                    ),
                  ),

                const SizedBox(width: AppSpacing.sm),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: _isHovered ? colorScheme.primary : colorScheme.outlineVariant,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
