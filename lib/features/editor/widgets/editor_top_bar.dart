import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../providers/editor_providers.dart';
import '../providers/page_providers.dart';

/// Top bar for the editor screen.
///
/// Contains back button, document title (editable on tap), page indicator,
/// and action buttons (page navigator toggle, more options).
class EditorTopBar extends ConsumerWidget {
  const EditorTopBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = context.colorScheme;
    final docAsync = ref.watch(editorDocumentProvider);
    final currentIndex = ref.watch(currentPageIndexProvider);
    final pageCount = ref.watch(pageCountProvider);
    final isDirty = ref.watch(editorDirtyProvider);
    final isNavVisible = ref.watch(isPageNavigatorVisibleProvider);

    final title = docAsync.whenOrNull(data: (doc) => doc.title) ?? '';

    return SafeArea(
      bottom: false,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        child: Row(
          children: [
            // ─── Back button ───
            IconButton(
              onPressed: () => _handleBack(context, ref),
              icon: const Icon(Icons.arrow_back_ios_new, size: 20),
              style: IconButton.styleFrom(
                foregroundColor: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),

            // ─── Title ───
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          title,
                          style: AppTypography.headlineMd.copyWith(
                            color: colorScheme.primary,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (isDirty)
                        Padding(
                          padding: const EdgeInsets.only(left: AppSpacing.xs),
                          child: Container(
                            width: 6,
                            height: 6,
                            decoration: BoxDecoration(
                              color: colorScheme.primary.withValues(alpha: 0.5),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                    ],
                  ),
                  if (pageCount > 0)
                    Text(
                      'Page ${currentIndex + 1} of $pageCount',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: colorScheme.onSurfaceVariant,
                          ),
                    ),
                ],
              ),
            ),

            // ─── Page navigator toggle ───
            IconButton(
              onPressed: () {
                ref.read(isPageNavigatorVisibleProvider.notifier).state =
                    !isNavVisible;
              },
              icon: Icon(
                isNavVisible
                    ? Icons.menu_open
                    : Icons.layers_outlined,
                size: 22,
              ),
              style: IconButton.styleFrom(
                foregroundColor: isNavVisible
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant,
              ),
            ),

            // ─── Save button ───
            IconButton(
              onPressed: isDirty
                  ? () => ref.read(editorDocumentProvider.notifier).save()
                  : null,
              icon: const Icon(Icons.save_outlined, size: 22),
              style: IconButton.styleFrom(
                foregroundColor: isDirty
                    ? colorScheme.primary
                    : colorScheme.onSurfaceVariant.withValues(alpha: 0.3),
              ),
            ),

            // ─── More options ───
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.more_vert, size: 22),
              style: IconButton.styleFrom(
                foregroundColor: colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _handleBack(BuildContext context, WidgetRef ref) async {
    final isDirty = ref.read(editorDirtyProvider);

    if (isDirty) {
      // Save before leaving.
      await ref.read(editorDocumentProvider.notifier).save();
    }

    if (context.mounted) {
      context.pop();
    }
  }
}
