import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/theme/app_shadows.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_typography.dart';

/// Notebook card matching Stitch design: cover image with gradient overlay,
/// color-coded bookmark spine, title, and metadata.
/// Includes hover elevation animation and Hero transition support.
class NotebookCard extends StatefulWidget {
  const NotebookCard({
    super.key,
    required this.id,
    required this.title,
    required this.subtitle,
    required this.spineColor,
    this.coverImageUrl,
    this.onTap,
  });

  final String id;
  final String title;
  final String subtitle;
  final Color spineColor;
  final String? coverImageUrl;
  final VoidCallback? onTap;

  @override
  State<NotebookCard> createState() => _NotebookCardState();
}

class _NotebookCardState extends State<NotebookCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Hero(
          tag: 'notebook-${widget.id}',
          child: AnimatedContainer(
            duration: AppConstants.durationMedium,
            curve: AppConstants.springCurve,
            transform: _isHovered
                ? (Matrix4.identity()..translateByDouble(0.0, -2.0, 0.0, 1.0))
                : Matrix4.identity(),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLowest,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: colorScheme.outlineVariant.withValues(alpha: 0.3),
              ),
              boxShadow: _isHovered
                  ? AppShadows.hoverElevation
                  : AppShadows.notebookCard,
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ─── Cover Image ───
                SizedBox(
                  height: AppConstants.notebookCoverHeight,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Cover
                      Container(
                        color: colorScheme.surfaceContainerLow,
                        child: widget.coverImageUrl != null
                            ? Image.network(
                                widget.coverImageUrl!,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => Center(
                                  child: Icon(
                                    Icons.book,
                                    size: 48,
                                    color: colorScheme.outlineVariant,
                                  ),
                                ),
                              )
                            : Center(
                                child: Icon(
                                  Icons.book,
                                  size: 48,
                                  color: colorScheme.outlineVariant,
                                ),
                              ),
                      ),

                      // Gradient overlay
                      Positioned.fill(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                colorScheme.surfaceContainerLowest.withValues(
                                  alpha: 0.5,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // Bookmark spine
                      Positioned(
                        left: AppSpacing.md,
                        bottom: 0,
                        child: Container(
                          width: 8,
                          height: 48,
                          decoration: BoxDecoration(
                            color: widget.spineColor.withValues(alpha: 0.9),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(2),
                              topRight: Radius.circular(4),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: widget.spineColor.withValues(alpha: 0.3),
                                blurRadius: 4,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // ─── Title & Metadata ───
                Padding(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: AppTypography.headlineMd.copyWith(
                          color: colorScheme.onSurface,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        widget.subtitle,
                        style: AppTypography.labelSm.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
