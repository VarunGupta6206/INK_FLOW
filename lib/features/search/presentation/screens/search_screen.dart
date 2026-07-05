import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../shared/widgets/search_input.dart';
import '../../../../shared/widgets/filter_chip_bar.dart';
import '../../../../shared/widgets/note_list_item.dart';
import '../../../../shared/widgets/ghost_outline_container.dart';

/// Smart Search screen matching Stitch design.
/// Fullscreen focused search with filters and categorized results.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  int _selectedFilter = 1; // Notebooks selected by default

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: Column(
                children: [
                  const SizedBox(height: AppSpacing.xl),

                  // Search header
                  Text(
                    'InkFlow',
                    style: AppTypography.headlineXl.copyWith(
                      color: colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Smart Search',
                    style: AppTypography.bodyLg.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // Search input
                  const SearchInput(autofocus: true),
                  const SizedBox(height: AppSpacing.xl),

                  // Filter chips
                  FilterChipBar(
                    labels: const ['Recent', 'Notebooks', 'Notes', 'Tags'],
                    icons: const [
                      Icons.history,
                      Icons.book,
                      Icons.notes,
                      Icons.sell,
                    ],
                    selectedIndex: _selectedFilter,
                    onSelected: (index) {
                      setState(() => _selectedFilter = index);
                    },
                  ),
                  const SizedBox(height: AppSpacing.xl),

                  // Notebooks results
                  _CategorySection(
                    title: 'NOTEBOOKS',
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: _SearchResultCard(
                              icon: Icons.book,
                              iconColor: colorScheme.primary,
                              title: 'Project Alpha',
                              subtitle: 'Last edited 2 hours ago',
                            ),
                          ),
                          const SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: _SearchResultCard(
                              icon: Icons.book,
                              iconColor: colorScheme.secondary,
                              title: 'Meeting Notes 2024',
                              subtitle: 'Last edited yesterday',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Notes results
                  _CategorySection(
                    title: 'NOTES',
                    children: [
                      NoteListItem(
                        title: 'Design System Overhaul Ideas',
                        subtitle:
                            'Thoughts on incorporating \'Analog Digitalism\' into the core components...',
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      NoteListItem(
                        title: 'Client Brief: Q3 Marketing',
                        subtitle:
                            'Review the deliverables for the upcoming campaign launch next month.',
                      ),
                    ],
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
        onPressed: () => Navigator.of(context).pop(),
        child: const Icon(Icons.arrow_back),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.startFloat,
    );
  }
}

class _CategorySection extends StatelessWidget {
  const _CategorySection({
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.only(bottom: AppSpacing.xs),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(color: colorScheme.outlineVariant),
            ),
          ),
          child: Text(
            title,
            style: AppTypography.labelMd.copyWith(
              color: colorScheme.onSurfaceVariant,
              letterSpacing: 2,
            ),
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        ...children,
      ],
    );
  }
}

class _SearchResultCard extends StatelessWidget {
  const _SearchResultCard({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color iconColor;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return GhostOutlineContainer(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.sm),
            decoration: BoxDecoration(
              color: colorScheme.surfaceContainerLow,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTypography.headlineMd.copyWith(
                    color: colorScheme.onSurface,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  subtitle,
                  style: AppTypography.bodyMd.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
