import '../domain/notebook.dart';
import 'mock_data_source.dart';

/// Repository contract for notebooks. Will be replaced with a SQLite-backed
/// implementation in a future version without changing the UI.
abstract class NotebookRepository {
  List<Notebook> getAll();
  List<Notebook> getFavorites();
  List<Notebook> getRecentlyModified({int limit = 5});
  List<Notebook> getByFolder(String folderId);
  Notebook? getById(String id);
  List<NotebookFolder> getFolders();
  NotebookFolder? getFolderById(String id);
}

/// In-memory implementation backed by [MockDataSource]. Synchronous because
/// mock data lives in process — future async sources will swap in cleanly.
class MockNotebookRepository implements NotebookRepository {
  const MockNotebookRepository();

  @override
  List<Notebook> getAll() => List.unmodifiable(MockDataSource.notebooks);

  @override
  List<Notebook> getFavorites() => MockDataSource.notebooks
      .where((n) => n.isFavorite)
      .toList(growable: false);

  @override
  List<Notebook> getRecentlyModified({int limit = 5}) {
    final sorted = [...MockDataSource.notebooks]
      ..sort((a, b) => b.lastModified.compareTo(a.lastModified));
    return sorted.take(limit).toList(growable: false);
  }

  @override
  List<Notebook> getByFolder(String folderId) => MockDataSource.notebooks
      .where((n) => n.folderId == folderId)
      .toList(growable: false);

  @override
  Notebook? getById(String id) {
    for (final n in MockDataSource.notebooks) {
      if (n.id == id) return n;
    }
    return null;
  }

  @override
  List<NotebookFolder> getFolders() =>
      List.unmodifiable(MockDataSource.folders);

  @override
  NotebookFolder? getFolderById(String id) {
    for (final f in MockDataSource.folders) {
      if (f.id == id) return f;
    }
    return null;
  }
}
