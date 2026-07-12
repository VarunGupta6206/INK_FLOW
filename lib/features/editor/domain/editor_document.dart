import 'package:flutter/foundation.dart';

import 'editor_page.dart';

/// A multi-page editor document linked to a notebook.
///
/// Represents the full editable content for a notebook entry. The
/// [notebookId] connects this document to the existing [Notebook] model
/// from the notebooks feature.
@immutable
class EditorDocument {
  const EditorDocument({
    required this.id,
    required this.notebookId,
    required this.title,
    required this.pages,
    required this.lastModified,
    this.isDraft = false,
  });

  /// Unique document identifier.
  final String id;

  /// Foreign key to the notebook this document belongs to.
  final String notebookId;

  /// Display title for the document.
  final String title;

  /// Ordered list of pages.
  final List<EditorPage> pages;

  /// Last modification timestamp (for auto-save tracking).
  final DateTime lastModified;

  /// Whether this document is an unsaved draft.
  final bool isDraft;

  /// Total number of pages.
  int get pageCount => pages.length;

  /// Total number of strokes across all pages.
  int get totalStrokes =>
      pages.fold<int>(0, (sum, page) => sum + page.strokes.length);

  EditorDocument copyWith({
    String? id,
    String? notebookId,
    String? title,
    List<EditorPage>? pages,
    DateTime? lastModified,
    bool? isDraft,
  }) {
    return EditorDocument(
      id: id ?? this.id,
      notebookId: notebookId ?? this.notebookId,
      title: title ?? this.title,
      pages: pages ?? this.pages,
      lastModified: lastModified ?? this.lastModified,
      isDraft: isDraft ?? this.isDraft,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorDocument &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
