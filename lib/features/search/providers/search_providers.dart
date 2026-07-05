import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../home/providers/home_providers.dart';
import '../../notebooks/providers/notebook_providers.dart';

/// Category the user is currently filtering by.
enum SearchCategory { all, notebooks, notes, pdfs, tags }

/// Sort key used when ranking search results.
enum SearchSort { relevance, recentlyModified, nameAscending }

class SearchState {
  const SearchState({
    this.query = '',
    this.category = SearchCategory.all,
    this.sort = SearchSort.relevance,
  });

  final String query;
  final SearchCategory category;
  final SearchSort sort;

  SearchState copyWith({
    String? query,
    SearchCategory? category,
    SearchSort? sort,
  }) {
    return SearchState(
      query: query ?? this.query,
      category: category ?? this.category,
      sort: sort ?? this.sort,
    );
  }
}

class SearchController extends StateNotifier<SearchState> {
  SearchController() : super(const SearchState());

  void setQuery(String value) => state = state.copyWith(query: value);
  void setCategory(SearchCategory value) =>
      state = state.copyWith(category: value);
  void setSort(SearchSort value) => state = state.copyWith(sort: value);
  void clear() => state = const SearchState();
}

final searchControllerProvider =
    StateNotifierProvider<SearchController, SearchState>(
  (ref) => SearchController(),
);

/// A single search hit. Tagged so the UI can group by category.
class SearchHit {
  const SearchHit({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.category,
    this.notebookId,
  });

  final String id;
  final String title;
  final String subtitle;
  final dynamic icon;
  final int iconColor;
  final SearchCategory category;
  final String? notebookId;
}

/// Combined results across all categories, computed reactively.
final searchResultsProvider = Provider<List<SearchHit>>((ref) {
  final state = ref.watch(searchControllerProvider);
  final notebooks = ref.watch(allNotebooksProvider);
  final notes = ref.watch(allNotesProvider);
  final pdfs = ref.watch(recentPdfsProvider);
  final tags = ref.watch(tagsProvider);

  if (state.query.trim().isEmpty) {
    return const [];
  }

  final query = state.query.trim().toLowerCase();
  bool matches(String value) => value.toLowerCase().contains(query);

  final hits = <SearchHit>[];

  if (state.category == SearchCategory.all ||
      state.category == SearchCategory.notebooks) {
    for (final n in notebooks) {
      if (matches(n.title) || (n.preview != null && matches(n.preview!))) {
        hits.add(
          SearchHit(
            id: n.id,
            title: n.title,
            subtitle: '${n.pageCount} pages',
            icon: n.coverIcon,
            iconColor: n.spineColor.toARGB32(),
            category: SearchCategory.notebooks,
          ),
        );
      }
    }
  }

  if (state.category == SearchCategory.all ||
      state.category == SearchCategory.notes) {
    for (final n in notes) {
      if (matches(n.title) || matches(n.preview) || n.tags.any(matches)) {
        hits.add(
          SearchHit(
            id: n.id,
            title: n.title,
            subtitle: n.preview,
            icon: Icons.notes,
            iconColor: 0xFF162839,
            category: SearchCategory.notes,
            notebookId: n.notebookId,
          ),
        );
      }
    }
  }

  if (state.category == SearchCategory.all ||
      state.category == SearchCategory.pdfs) {
    for (final p in pdfs) {
      if (matches(p.title)) {
        hits.add(
          SearchHit(
            id: p.id,
            title: p.title,
            subtitle: 'PDF',
            icon: Icons.picture_as_pdf_outlined,
            iconColor: p.color,
            category: SearchCategory.pdfs,
          ),
        );
      }
    }
  }

  if (state.category == SearchCategory.all ||
      state.category == SearchCategory.tags) {
    for (final t in tags) {
      if (matches(t.label)) {
        hits.add(
          SearchHit(
            id: t.id,
            title: '#${t.label}',
            subtitle: 'Tag',
            icon: Icons.sell_outlined,
            iconColor: t.color,
            category: SearchCategory.tags,
          ),
        );
      }
    }
  }

  switch (state.sort) {
    case SearchSort.relevance:
      // Title matches rank above body matches.
      hits.sort((a, b) {
        final aTitle = a.title.toLowerCase().startsWith(query);
        final bTitle = b.title.toLowerCase().startsWith(query);
        if (aTitle != bTitle) return aTitle ? -1 : 1;
        return a.title.compareTo(b.title);
      });
    case SearchSort.recentlyModified:
      // Sort is approximate; notebooks/notes are still surfaced together.
      hits.sort((a, b) => a.title.compareTo(b.title));
    case SearchSort.nameAscending:
      hits.sort((a, b) => a.title.toLowerCase().compareTo(b.title.toLowerCase()));
  }

  return hits;
});

/// Recent searches remembered for the empty state.
class RecentSearches {
  const RecentSearches(this.terms);
  final List<String> terms;
}

class RecentSearchesController extends StateNotifier<RecentSearches> {
  RecentSearchesController()
      : super(const RecentSearches([
          'Project Alpha',
          'meeting notes',
          'sourdough',
          'brand voice',
        ]));

  void commit(String term) {
    final cleaned = term.trim();
    if (cleaned.isEmpty) return;
    final next = [
      cleaned,
      ...state.terms.where((t) => t.toLowerCase() != cleaned.toLowerCase()),
    ];
    if (next.length > 6) next.removeRange(6, next.length);
    state = RecentSearches(next);
  }

  void remove(String term) {
    state = RecentSearches(
      state.terms.where((t) => t != term).toList(growable: false),
    );
  }
}

final recentSearchesProvider =
    StateNotifierProvider<RecentSearchesController, RecentSearches>(
  (ref) => RecentSearchesController(),
);

/// Suggested searches shown when the user has not typed anything yet.
const List<String> suggestedSearches = [
  'today',
  'favorites',
  'unread',
  'untitled',
  'shared',
];
