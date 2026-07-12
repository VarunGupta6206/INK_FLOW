import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../data/editor_repository.dart';
import '../data/mock_editor_data.dart';
import '../domain/editor_document.dart';

/// Provides the [EditorRepository] singleton from GetIt.
final editorRepositoryProvider = Provider<EditorRepository>(
  (_) => getIt<EditorRepository>(),
);

/// Manages the currently loaded [EditorDocument].
///
/// Handles loading, saving, auto-save drafts, and dirty tracking.
final editorDocumentProvider =
    StateNotifierProvider.autoDispose<EditorDocumentNotifier, AsyncValue<EditorDocument>>(
  (ref) => EditorDocumentNotifier(ref.watch(editorRepositoryProvider)),
);

/// Whether the document has unsaved changes.
final editorDirtyProvider = Provider.autoDispose<bool>((ref) {
  final notifier = ref.watch(editorDocumentProvider.notifier);
  return notifier.isDirty;
});

/// Notifier that manages the active editor document lifecycle.
class EditorDocumentNotifier extends StateNotifier<AsyncValue<EditorDocument>> {
  EditorDocumentNotifier(this._repository) : super(const AsyncValue.loading());

  final EditorRepository _repository;
  Timer? _autoSaveTimer;
  bool _isDirty = false;

  /// Whether there are unsaved changes.
  bool get isDirty => _isDirty;

  /// Auto-save debounce duration.
  static const _autoSaveDelay = Duration(seconds: 5);

  /// Loads a document for the given notebook, creating a default if none
  /// exists.
  Future<void> loadDocument({
    required String notebookId,
    required String title,
  }) async {
    state = const AsyncValue.loading();

    try {
      // Try draft recovery first.
      var doc = await _repository.recoverDraft(notebookId);

      // Fall back to saved document.
      doc ??= await _repository.loadDocument(notebookId);

      // Create default document if this notebook has never been opened.
      doc ??= MockEditorData.createDefaultDocument(
        notebookId: notebookId,
        title: title,
      );

      state = AsyncValue.data(doc);
      _isDirty = doc.isDraft;
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  /// Updates the document (called after every command execution).
  void updateDocument(EditorDocument document) {
    state = AsyncValue.data(document.copyWith(
      lastModified: DateTime.now(),
    ));
    _isDirty = true;
    _scheduleAutoSave();
  }

  /// Updates the document title.
  void updateTitle(String title) {
    state.whenData((doc) {
      state = AsyncValue.data(doc.copyWith(title: title));
      _isDirty = true;
      _scheduleAutoSave();
    });
  }

  /// Saves the document immediately.
  Future<void> save() async {
    final doc = state.valueOrNull;
    if (doc == null) return;

    await _repository.saveDocument(doc);
    _isDirty = false;
    _autoSaveTimer?.cancel();
  }

  /// Schedules a draft save after the debounce period.
  void _scheduleAutoSave() {
    _autoSaveTimer?.cancel();
    _autoSaveTimer = Timer(_autoSaveDelay, () {
      _saveDraft();
    });
  }

  /// Saves a draft without clearing the dirty flag.
  Future<void> _saveDraft() async {
    final doc = state.valueOrNull;
    if (doc == null) return;

    try {
      await _repository.saveDraft(doc);
      debugPrint('[InkFlow] Draft saved for ${doc.notebookId}');
    } catch (e) {
      debugPrint('[InkFlow] Draft save failed: $e');
    }
  }

  @override
  void dispose() {
    _autoSaveTimer?.cancel();
    // Fire final draft save on dispose.
    if (_isDirty) {
      final doc = state.valueOrNull;
      if (doc != null) {
        _repository.saveDraft(doc);
      }
    }
    super.dispose();
  }
}
