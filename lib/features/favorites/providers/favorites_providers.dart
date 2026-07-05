import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../notebooks/domain/notebook.dart';
import '../../notebooks/providers/notebook_providers.dart';

/// View mode for the favorites screen — grid or list of notebooks/notes.
enum FavoritesViewMode { grid, list }

final favoritesViewModeProvider = StateProvider<FavoritesViewMode>(
  (ref) => FavoritesViewMode.grid,
);

/// All favorited notebooks (typed).
final favoritedNotebooksListProvider = Provider<List<Notebook>>(
  (ref) => ref.watch(favoriteNotebooksProvider),
);
