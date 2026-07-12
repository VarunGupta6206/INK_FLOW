import 'package:flutter/foundation.dart';

import 'editor_document.dart';
import 'editor_page.dart';
import 'stroke.dart';

/// Abstract command that can be executed and undone.
///
/// Implements the Command pattern for the editor's undo/redo stack.
/// Each concrete command captures enough state to reverse its effect.
@immutable
abstract class EditorCommand {
  const EditorCommand();

  /// Apply this command to [document] and return the resulting document.
  EditorDocument execute(EditorDocument document);

  /// Reverse this command on [document] and return the resulting document.
  EditorDocument undo(EditorDocument document);

  /// Human-readable description for debugging.
  String get description;
}

/// Adds a stroke to a specific page.
class AddStrokeCommand extends EditorCommand {
  const AddStrokeCommand({
    required this.pageId,
    required this.stroke,
  });

  final String pageId;
  final Stroke stroke;

  @override
  EditorDocument execute(EditorDocument document) {
    return _updatePage(document, pageId, (page) {
      return page.copyWith(strokes: [...page.strokes, stroke]);
    });
  }

  @override
  EditorDocument undo(EditorDocument document) {
    return _updatePage(document, pageId, (page) {
      return page.copyWith(
        strokes: page.strokes.where((s) => s.id != stroke.id).toList(),
      );
    });
  }

  @override
  String get description => 'Add stroke';
}

/// Erases (removes) a stroke from a specific page.
class EraseStrokeCommand extends EditorCommand {
  const EraseStrokeCommand({
    required this.pageId,
    required this.stroke,
  });

  final String pageId;
  final Stroke stroke;

  @override
  EditorDocument execute(EditorDocument document) {
    return _updatePage(document, pageId, (page) {
      return page.copyWith(
        strokes: page.strokes.where((s) => s.id != stroke.id).toList(),
      );
    });
  }

  @override
  EditorDocument undo(EditorDocument document) {
    return _updatePage(document, pageId, (page) {
      return page.copyWith(strokes: [...page.strokes, stroke]);
    });
  }

  @override
  String get description => 'Erase stroke';
}

/// Erases multiple strokes in a single command (for stroke-mode eraser).
class EraseMultipleStrokesCommand extends EditorCommand {
  const EraseMultipleStrokesCommand({
    required this.pageId,
    required this.strokes,
  });

  final String pageId;
  final List<Stroke> strokes;

  @override
  EditorDocument execute(EditorDocument document) {
    final ids = strokes.map((s) => s.id).toSet();
    return _updatePage(document, pageId, (page) {
      return page.copyWith(
        strokes: page.strokes.where((s) => !ids.contains(s.id)).toList(),
      );
    });
  }

  @override
  EditorDocument undo(EditorDocument document) {
    return _updatePage(document, pageId, (page) {
      return page.copyWith(strokes: [...page.strokes, ...strokes]);
    });
  }

  @override
  String get description => 'Erase ${strokes.length} strokes';
}

/// Adds a new page to the document.
class AddPageCommand extends EditorCommand {
  const AddPageCommand({required this.page, required this.index});

  final EditorPage page;
  final int index;

  @override
  EditorDocument execute(EditorDocument document) {
    final pages = [...document.pages]..insert(index, page);
    return document.copyWith(pages: _reindexPages(pages));
  }

  @override
  EditorDocument undo(EditorDocument document) {
    final pages = document.pages.where((p) => p.id != page.id).toList();
    return document.copyWith(pages: _reindexPages(pages));
  }

  @override
  String get description => 'Add page';
}

/// Deletes a page from the document.
class DeletePageCommand extends EditorCommand {
  const DeletePageCommand({
    required this.page,
    required this.originalIndex,
  });

  final EditorPage page;
  final int originalIndex;

  @override
  EditorDocument execute(EditorDocument document) {
    final pages = document.pages.where((p) => p.id != page.id).toList();
    return document.copyWith(pages: _reindexPages(pages));
  }

  @override
  EditorDocument undo(EditorDocument document) {
    final pages = [...document.pages]
      ..insert(originalIndex.clamp(0, document.pages.length), page);
    return document.copyWith(pages: _reindexPages(pages));
  }

  @override
  String get description => 'Delete page';
}

/// Duplicates a page and inserts the copy after the original.
class DuplicatePageCommand extends EditorCommand {
  const DuplicatePageCommand({
    required this.originalPageId,
    required this.duplicatedPage,
  });

  final String originalPageId;
  final EditorPage duplicatedPage;

  @override
  EditorDocument execute(EditorDocument document) {
    final index = document.pages.indexWhere((p) => p.id == originalPageId);
    if (index == -1) return document;
    final pages = [...document.pages]..insert(index + 1, duplicatedPage);
    return document.copyWith(pages: _reindexPages(pages));
  }

  @override
  EditorDocument undo(EditorDocument document) {
    final pages =
        document.pages.where((p) => p.id != duplicatedPage.id).toList();
    return document.copyWith(pages: _reindexPages(pages));
  }

  @override
  String get description => 'Duplicate page';
}

/// Reorders a page from [oldIndex] to [newIndex].
class ReorderPageCommand extends EditorCommand {
  const ReorderPageCommand({
    required this.oldIndex,
    required this.newIndex,
  });

  final int oldIndex;
  final int newIndex;

  @override
  EditorDocument execute(EditorDocument document) {
    final pages = [...document.pages];
    final page = pages.removeAt(oldIndex);
    pages.insert(newIndex.clamp(0, pages.length), page);
    return document.copyWith(pages: _reindexPages(pages));
  }

  @override
  EditorDocument undo(EditorDocument document) {
    final pages = [...document.pages];
    final page = pages.removeAt(newIndex.clamp(0, pages.length - 1));
    pages.insert(oldIndex.clamp(0, pages.length), page);
    return document.copyWith(pages: _reindexPages(pages));
  }

  @override
  String get description => 'Reorder page';
}

/// Clears all strokes from a page.
class ClearPageCommand extends EditorCommand {
  const ClearPageCommand({
    required this.pageId,
    required this.previousStrokes,
  });

  final String pageId;
  final List<Stroke> previousStrokes;

  @override
  EditorDocument execute(EditorDocument document) {
    return _updatePage(document, pageId, (page) {
      return page.copyWith(strokes: const []);
    });
  }

  @override
  EditorDocument undo(EditorDocument document) {
    return _updatePage(document, pageId, (page) {
      return page.copyWith(strokes: previousStrokes);
    });
  }

  @override
  String get description => 'Clear page';
}

// ─── Helpers ───

/// Applies [updater] to the page with [pageId] inside [document].
EditorDocument _updatePage(
  EditorDocument document,
  String pageId,
  EditorPage Function(EditorPage page) updater,
) {
  final pages = document.pages.map((page) {
    if (page.id == pageId) return updater(page);
    return page;
  }).toList();
  return document.copyWith(pages: pages);
}

/// Reassigns [sortOrder] based on list position.
List<EditorPage> _reindexPages(List<EditorPage> pages) {
  return [
    for (int i = 0; i < pages.length; i++) pages[i].copyWith(sortOrder: i),
  ];
}
