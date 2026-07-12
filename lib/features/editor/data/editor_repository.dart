import '../domain/editor_document.dart';

/// Repository contract for editor documents.
///
/// Designed so the mock implementation can be swapped for SQLite, Firebase,
/// or CloudKit without changing any provider or widget code.
abstract class EditorRepository {
  /// Loads the editor document for a given notebook.
  /// Returns `null` if no document exists yet.
  Future<EditorDocument?> loadDocument(String notebookId);

  /// Persists the document to permanent storage.
  Future<void> saveDocument(EditorDocument document);

  /// Saves a draft copy for crash recovery.
  Future<void> saveDraft(EditorDocument document);

  /// Attempts to recover a previously saved draft.
  Future<EditorDocument?> recoverDraft(String notebookId);

  /// Removes a draft after successful save or intentional discard.
  Future<void> deleteDraft(String notebookId);
}

/// In-memory mock implementation of [EditorRepository].
///
/// Stores documents in a simple map. Auto-save drafts are kept in a
/// separate map to simulate the two-tier storage pattern.
class MockEditorRepository implements EditorRepository {
  MockEditorRepository();

  final Map<String, EditorDocument> _documents = {};
  final Map<String, EditorDocument> _drafts = {};

  @override
  Future<EditorDocument?> loadDocument(String notebookId) async {
    // Simulate small I/O delay.
    await Future<void>.delayed(const Duration(milliseconds: 50));
    return _documents[notebookId];
  }

  @override
  Future<void> saveDocument(EditorDocument document) async {
    await Future<void>.delayed(const Duration(milliseconds: 30));
    _documents[document.notebookId] = document.copyWith(isDraft: false);
    // Clear any stale draft on successful save.
    _drafts.remove(document.notebookId);
  }

  @override
  Future<void> saveDraft(EditorDocument document) async {
    _drafts[document.notebookId] = document.copyWith(isDraft: true);
  }

  @override
  Future<EditorDocument?> recoverDraft(String notebookId) async {
    return _drafts[notebookId];
  }

  @override
  Future<void> deleteDraft(String notebookId) async {
    _drafts.remove(notebookId);
  }
}
