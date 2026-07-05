import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../data/note_repository.dart';
import '../data/notebook_repository.dart';
import '../domain/note.dart';
import '../domain/notebook.dart';

/// Read-only access to the notebook repository.
final notebookRepositoryProvider = Provider<NotebookRepository>(
  (_) => getIt<NotebookRepository>(),
);

/// Read-only access to the note repository.
final noteRepositoryProvider = Provider<NoteRepository>(
  (_) => getIt<NoteRepository>(),
);

/// All folders surfaced in the notebook dashboard.
final foldersProvider = Provider<List<NotebookFolder>>(
  (ref) => ref.watch(notebookRepositoryProvider).getFolders(),
);

/// All notebooks, unsorted. UI is responsible for sorting / filtering.
final allNotebooksProvider = Provider<List<Notebook>>(
  (ref) => ref.watch(notebookRepositoryProvider).getAll(),
);

/// Favorite notebooks, used by home and favorites screens.
final favoriteNotebooksProvider = Provider<List<Notebook>>(
  (ref) => ref.watch(notebookRepositoryProvider).getFavorites(),
);

/// Recently modified notebooks, used in the home dashboard.
final recentNotebooksProvider = Provider<List<Notebook>>(
  (ref) => ref
      .watch(notebookRepositoryProvider)
      .getRecentlyModified(limit: 5),
);

/// All notes, unsorted. Sorting/filtering is the UI's job.
final allNotesProvider = Provider<List<Note>>(
  (ref) => ref.watch(noteRepositoryProvider).getAll(),
);

/// Favorite notes, used in the home dashboard and favorites screen.
final favoriteNotesProvider = Provider<List<Note>>(
  (ref) => ref.watch(noteRepositoryProvider).getFavorites(),
);

/// Recently modified notes, used in the home dashboard.
final recentNotesProvider = Provider<List<Note>>(
  (ref) => ref.watch(noteRepositoryProvider).getRecentlyModified(limit: 5),
);

/// Notebooks belonging to a particular folder. Family for parameterization.
final notebooksByFolderProvider =
    Provider.family<List<Notebook>, String>((ref, folderId) {
  return ref.watch(notebookRepositoryProvider).getByFolder(folderId);
});

/// Sort selection for the notebook dashboard.
final notebookSortProvider = StateProvider<NotebookSort>(
  (ref) => NotebookSort.recentlyModified,
);

/// View mode selection (grid/list) for the notebook dashboard.
final notebookViewModeProvider = StateProvider<NotebookViewMode>(
  (ref) => NotebookViewMode.grid,
);

/// Folder filter — null means "all folders".
final notebookFolderFilterProvider = StateProvider<String?>((ref) => null);

/// Favorites filter toggle on the notebook dashboard.
final notebookFavoritesOnlyProvider = StateProvider<bool>((ref) => false);

/// Derived: notebooks after applying sort + folder + favorites filter.
final filteredNotebooksProvider = Provider<List<Notebook>>((ref) {
  final all = ref.watch(allNotebooksProvider);
  final sort = ref.watch(notebookSortProvider);
  final folderFilter = ref.watch(notebookFolderFilterProvider);
  final favoritesOnly = ref.watch(notebookFavoritesOnlyProvider);

  final result = <Notebook>[...all];

  if (folderFilter != null) {
    result.retainWhere((n) => n.folderId == folderFilter);
  }
  if (favoritesOnly) {
    result.retainWhere((n) => n.isFavorite);
  }

  switch (sort) {
    case NotebookSort.recentlyModified:
      result.sort((a, b) => b.lastModified.compareTo(a.lastModified));
    case NotebookSort.nameAscending:
      result.sort(
        (a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()),
      );
    case NotebookSort.pageCount:
      result.sort((a, b) => b.pageCount.compareTo(a.pageCount));
    case NotebookSort.favorites:
      result.sort((a, b) {
        if (a.isFavorite != b.isFavorite) {
          return a.isFavorite ? -1 : 1;
        }
        return b.lastModified.compareTo(a.lastModified);
      });
  }
  return result;
});
