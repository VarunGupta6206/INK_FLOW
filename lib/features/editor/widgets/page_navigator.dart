import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../domain/editor_command.dart';
import '../domain/editor_page.dart';
import '../providers/command_providers.dart';
import '../providers/editor_providers.dart';
import '../providers/page_providers.dart';
import 'page_thumbnail.dart';

const _uuid = Uuid();

/// Slide-in side panel for navigating and managing pages.
///
/// Shows page thumbnails, supports add/duplicate/delete, and highlights
/// the currently selected page.
class PageNavigator extends ConsumerWidget {
  const PageNavigator({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isVisible = ref.watch(isPageNavigatorVisibleProvider);
    final pages = ref.watch(allPagesProvider);
    final currentIndex = ref.watch(currentPageIndexProvider);
    final colorScheme = context.colorScheme;

    return AnimatedSlide(
      offset: isVisible ? Offset.zero : const Offset(-1, 0),
      duration: AppConstants.durationSlow,
      curve: AppConstants.springCurve,
      child: AnimatedOpacity(
        opacity: isVisible ? 1.0 : 0.0,
        duration: AppConstants.durationMedium,
        child: IgnorePointer(
          ignoring: !isVisible,
          child: Container(
            width: AppConstants.pageNavigatorWidth,
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow.withValues(alpha: 0.95),
              border: Border(
                right: BorderSide(color: colorScheme.outlineVariant),
              ),
            ),
            child: ClipRRect(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                child: SafeArea(
                  right: false,
                  child: Column(
                    children: [
                      // Header.
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.md,
                          vertical: AppSpacing.sm,
                        ),
                        child: Row(
                          children: [
                            Text(
                              'PAGES',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                    letterSpacing: 2,
                                  ),
                            ),
                            const Spacer(),
                            Text(
                              '${pages.length}',
                              style: Theme.of(context)
                                  .textTheme
                                  .labelSmall
                                  ?.copyWith(
                                    color: colorScheme.onSurfaceVariant,
                                  ),
                            ),
                          ],
                        ),
                      ),

                      const Divider(height: 1),

                      // Page list.
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.all(AppSpacing.sm),
                          itemCount: pages.length,
                          itemBuilder: (context, index) {
                            return PageThumbnail(
                              page: pages[index],
                              pageNumber: index + 1,
                              isSelected: index == currentIndex,
                              canDelete: pages.length > 1,
                              onTap: () {
                                ref
                                    .read(currentPageIndexProvider.notifier)
                                    .state = index;
                              },
                              onDuplicate: () =>
                                  _duplicatePage(ref, pages[index]),
                              onDelete: () =>
                                  _deletePage(ref, pages[index], index),
                            );
                          },
                        ),
                      ),

                      // Add page button.
                      Padding(
                        padding: const EdgeInsets.all(AppSpacing.sm),
                        child: SizedBox(
                          width: double.infinity,
                          child: OutlinedButton.icon(
                            onPressed: () => _addPage(ref, pages.length),
                            icon: const Icon(Icons.add, size: 18),
                            label: const Text('Add Page'),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: colorScheme.primary,
                              side: BorderSide(
                                color: colorScheme.outlineVariant,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              padding: const EdgeInsets.symmetric(
                                vertical: AppSpacing.sm,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _addPage(WidgetRef ref, int pageCount) {
    final newPage = EditorPage(
      id: _uuid.v4(),
      background: PageBackground.dotted,
      sortOrder: pageCount,
      createdAt: DateTime.now(),
    );

    ref.read(commandStackProvider.notifier).execute(
          AddPageCommand(page: newPage, index: pageCount),
        );

    ref.read(currentPageIndexProvider.notifier).state = pageCount;
  }

  void _duplicatePage(WidgetRef ref, EditorPage page) {
    final duplicate = page.copyWith(
      id: _uuid.v4(),
      createdAt: DateTime.now(),
    );

    ref.read(commandStackProvider.notifier).execute(
          DuplicatePageCommand(
            originalPageId: page.id,
            duplicatedPage: duplicate,
          ),
        );
  }

  void _deletePage(WidgetRef ref, EditorPage page, int index) {
    final doc = ref.read(editorDocumentProvider).valueOrNull;
    if (doc == null || doc.pages.length <= 1) return;

    ref.read(commandStackProvider.notifier).execute(
          DeletePageCommand(page: page, originalIndex: index),
        );

    // Adjust current page index if needed.
    final currentIndex = ref.read(currentPageIndexProvider);
    if (currentIndex >= doc.pages.length - 1) {
      ref.read(currentPageIndexProvider.notifier).state =
          (doc.pages.length - 2).clamp(0, doc.pages.length - 2);
    }
  }
}
