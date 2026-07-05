import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../../shared/widgets/filter_chip_bar.dart';
import '../../../../shared/widgets/search_input.dart';
import '../../providers/search_providers.dart';
import '../../widgets/recent_searches_section.dart';
import '../../widgets/search_results_list.dart';
import '../../widgets/suggested_searches_section.dart';

/// Smart Search screen matching Stitch design.
/// Fullscreen focused search with animated input, filters, recent/suggested
/// searches, and live results backed by providers.
class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  late final TextEditingController _textController;

  @override
  void initState() {
    super.initState();
    _textController = TextEditingController();
  }

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _onQueryChanged(String value) {
    ref.read(searchControllerProvider.notifier).setQuery(value);
  }

  void _onSubmitted(String value) {
    ref.read(recentSearchesProvider.notifier).commit(value);
  }

  void _selectTerm(String term) {
    _textController.text = term;
    _textController.selection = TextSelection.fromPosition(
      TextPosition(offset: term.length),
    );
    ref.read(searchControllerProvider.notifier).setQuery(term);
    ref.read(recentSearchesProvider.notifier).commit(term);
  }

  void _selectCategory(int index) {
    const categories = [
      SearchCategory.all,
      SearchCategory.notebooks,
      SearchCategory.notes,
      SearchCategory.pdfs,
      SearchCategory.tags,
    ];
    ref.read(searchControllerProvider.notifier).setCategory(categories[index]);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final searchState = ref.watch(searchControllerProvider);
    final results = ref.watch(searchResultsProvider);
    final hasQuery = searchState.query.trim().isNotEmpty;

    final categoryIndex = SearchCategory.values.indexOf(searchState.category);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: AppSpacing.xl),

                  // Search header
                  Center(
                    child: Text(
                      'InkFlow',
                      style: AppTypography.headlineXl.copyWith(
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Center(
                    child: Text(
                      'Smart Search',
                      style: AppTypography.bodyLg.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // Search input
                  SearchInput(
                    controller: _textController,
                    autofocus: true,
                    onChanged: _onQueryChanged,
                    onSubmitted: _onSubmitted,
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // Filter chips
                  FilterChipBar(
                    labels: const ['All', 'Notebooks', 'Notes', 'PDFs', 'Tags'],
                    icons: const [
                      Icons.search,
                      Icons.book,
                      Icons.notes,
                      Icons.picture_as_pdf_outlined,
                      Icons.sell,
                    ],
                    selectedIndex: categoryIndex,
                    onSelected: _selectCategory,
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // ─── Empty state: recent + suggested ───
                  if (!hasQuery) ...[
                    RecentSearchesSection(onTapSearch: _selectTerm),
                    const SizedBox(height: AppSpacing.xl),
                    SuggestedSearchesSection(onTapSuggestion: _selectTerm),
                  ],

                  // ─── Results ───
                  if (hasQuery && results.isNotEmpty)
                    const SearchResultsList(),

                  // ─── No results ───
                  if (hasQuery && results.isEmpty)
                    const Padding(
                      padding: EdgeInsets.only(top: AppSpacing.xl),
                      child: EmptyState(
                        icon: Icons.search_off,
                        title: 'No results found',
                        subtitle:
                            'Try a different search term or adjust your filters.',
                      ),
                    ),

                  const SizedBox(height: 120),
                ],
              ),
            ),
          ),
        ),
      ),
      // Back button
      floatingActionButton: FloatingActionButton.small(
        onPressed: () => context.canPop()
            ? context.pop()
            : context.go('/'),
        child: const Icon(Icons.arrow_back),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }
}
