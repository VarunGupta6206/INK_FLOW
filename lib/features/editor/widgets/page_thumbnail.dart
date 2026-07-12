import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../domain/editor_page.dart';

/// Miniature page preview in the page navigator sidebar.
///
/// Renders a small card with the page background pattern, a page number,
/// and a selected-state border. Tapping navigates to that page.
class PageThumbnail extends StatelessWidget {
  const PageThumbnail({
    super.key,
    required this.page,
    required this.pageNumber,
    required this.isSelected,
    required this.onTap,
    required this.onDuplicate,
    required this.onDelete,
    required this.canDelete,
  });

  final EditorPage page;
  final int pageNumber;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback onDuplicate;
  final VoidCallback onDelete;
  final bool canDelete;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return GestureDetector(
      onTap: onTap,
      onLongPress: () => _showContextMenu(context),
      child: AnimatedContainer(
        duration: AppConstants.durationFast,
        curve: Curves.easeInOut,
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected
                ? colorScheme.primary
                : colorScheme.outlineVariant.withValues(alpha: 0.3),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: colorScheme.primary.withValues(alpha: 0.15),
                    blurRadius: 8,
                  ),
                ]
              : null,
        ),
        child: Column(
          children: [
            // Thumbnail area.
            AspectRatio(
              aspectRatio: 3 / 4,
              child: ClipRRect(
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(7)),
                child: Container(
                  color: colorScheme.surface,
                  child: CustomPaint(
                    painter: _ThumbnailBackgroundPainter(
                      background: page.background,
                      patternColor: colorScheme.surfaceContainerHighest,
                    ),
                    child: page.strokes.isNotEmpty
                        ? Center(
                            child: Icon(
                              Icons.draw,
                              size: 16,
                              color: colorScheme.onSurfaceVariant
                                  .withValues(alpha: 0.3),
                            ),
                          )
                        : null,
                  ),
                ),
              ),
            ),

            // Page number.
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text(
                '$pageNumber',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: isSelected
                          ? colorScheme.primary
                          : colorScheme.onSurfaceVariant,
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showContextMenu(BuildContext context) {
    final colorScheme = context.colorScheme;

    showModalBottomSheet<void>(
      context: context,
      backgroundColor: colorScheme.surfaceContainerLowest,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: AppSpacing.sm),
            Container(
              width: 32,
              height: 4,
              decoration: BoxDecoration(
                color: colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            ListTile(
              leading: const Icon(Icons.copy),
              title: const Text('Duplicate Page'),
              onTap: () {
                Navigator.of(ctx).pop();
                onDuplicate();
              },
            ),
            if (canDelete)
              ListTile(
                leading: Icon(Icons.delete_outline,
                    color: colorScheme.error),
                title: Text('Delete Page',
                    style: TextStyle(color: colorScheme.error)),
                onTap: () {
                  Navigator.of(ctx).pop();
                  onDelete();
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// Simplified background painter for thumbnails.
class _ThumbnailBackgroundPainter extends CustomPainter {
  _ThumbnailBackgroundPainter({
    required this.background,
    required this.patternColor,
  });

  final PageBackground background;
  final Color patternColor;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = patternColor.withValues(alpha: 0.2)
      ..style = PaintingStyle.fill;

    switch (background) {
      case PageBackground.blank:
        break;
      case PageBackground.dotted:
        const spacing = 8.0;
        for (double x = spacing; x < size.width; x += spacing) {
          for (double y = spacing; y < size.height; y += spacing) {
            canvas.drawCircle(Offset(x, y), 0.3, paint);
          }
        }
      case PageBackground.ruled:
        paint.style = PaintingStyle.stroke;
        paint.strokeWidth = 0.3;
        const spacing = 6.0;
        for (double y = spacing * 2; y < size.height; y += spacing) {
          canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
        }
      case PageBackground.grid:
        paint.style = PaintingStyle.stroke;
        paint.strokeWidth = 0.3;
        const spacing = 8.0;
        for (double x = spacing; x < size.width; x += spacing) {
          canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
        }
        for (double y = spacing; y < size.height; y += spacing) {
          canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
        }
    }
  }

  @override
  bool shouldRepaint(covariant _ThumbnailBackgroundPainter old) =>
      background != old.background;
}
