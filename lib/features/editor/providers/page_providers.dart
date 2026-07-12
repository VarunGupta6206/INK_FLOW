import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/editor_page.dart';
import 'editor_providers.dart';

/// Index of the currently displayed page.
final currentPageIndexProvider = StateProvider.autoDispose<int>(
  (ref) => 0,
);

/// Derived: the current [EditorPage] based on document and index.
final currentPageProvider = Provider.autoDispose<EditorPage?>((ref) {
  final docAsync = ref.watch(editorDocumentProvider);
  final index = ref.watch(currentPageIndexProvider);

  return docAsync.whenOrNull(
    data: (doc) {
      if (index >= 0 && index < doc.pages.length) {
        return doc.pages[index];
      }
      return doc.pages.isNotEmpty ? doc.pages.first : null;
    },
  );
});

/// Derived: total page count from the active document.
final pageCountProvider = Provider.autoDispose<int>((ref) {
  final docAsync = ref.watch(editorDocumentProvider);
  return docAsync.whenOrNull(data: (doc) => doc.pageCount) ?? 0;
});

/// Whether the page navigator sidebar is visible.
final isPageNavigatorVisibleProvider = StateProvider.autoDispose<bool>(
  (ref) => false,
);

/// Derived: list of all pages for the thumbnail sidebar.
final allPagesProvider = Provider.autoDispose<List<EditorPage>>((ref) {
  final docAsync = ref.watch(editorDocumentProvider);
  return docAsync.whenOrNull(data: (doc) => doc.pages) ?? const [];
});
