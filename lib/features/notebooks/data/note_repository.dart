import '../domain/note.dart';
import '../../notebooks/data/mock_data_source.dart';

abstract class NoteRepository {
  List<Note> getAll();
  List<Note> getFavorites();
  List<Note> getByNotebook(String notebookId);
  List<Note> getRecentlyModified({int limit = 5});
}

class MockNoteRepository implements NoteRepository {
  const MockNoteRepository();

  @override
  List<Note> getAll() => List.unmodifiable(MockDataSource.notes);

  @override
  List<Note> getFavorites() => MockDataSource.notes
      .where((n) => n.isFavorite)
      .toList(growable: false);

  @override
  List<Note> getByNotebook(String notebookId) => MockDataSource.notes
      .where((n) => n.notebookId == notebookId)
      .toList(growable: false);

  @override
  List<Note> getRecentlyModified({int limit = 5}) {
    final sorted = [...MockDataSource.notes]
      ..sort((a, b) => b.lastModified.compareTo(a.lastModified));
    return sorted.take(limit).toList(growable: false);
  }
}
