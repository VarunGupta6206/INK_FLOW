import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../providers/search_providers.dart';

/// Recent searches list with delete action and tap-to-search.
class RecentSearchesSection extends ConsumerWidget {
  const RecentSearchesSection({
    super.key,
    required this.onTapSearch,
  });

  final ValueChanged<String> onTapSearch;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recent = ref.watch(recentSearchesProvider);
    final colorScheme = context.colorScheme;

    if (recent.terms.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'RECENT',
          style: AppTypography.labelMd.copyWith(
            color: colorScheme.onSurfaceVariant,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        ...recent.terms.map(
          (term) => _RecentSearchTile(
            term: term,
            onTap: () => onTapSearch(term),
            onDelete: () {
              ref.read(recentSearchesProvider.notifier).remove(term);
            },
          ),
        ),
      ],
    );
  }
}

class _RecentSearchTile extends StatefulWidget {
  const _RecentSearchTile({
    required this.term,
    required this.onTap,
    required this.onDelete,
  });

  final String term;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  @override
  State<_RecentSearchTile> createState() => _RecentSearchTileState();
}

class _RecentSearchTileState extends State<_RecentSearchTile> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(8),
          child: AnimatedContainer(
            duration: AppConstants.durationFast,
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm + 2,
            ),
            child: Row(
              children: [
                Icon(
                  Icons.history,
                  size: 18,
                  color: colorScheme.onSurfaceVariant,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    widget.term,
                    style: AppTypography.bodyMd.copyWith(
                      color: _isHovered
                          ? colorScheme.primary
                          : colorScheme.onSurface,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: widget.onDelete,
                  child: Icon(
                    Icons.close,
                    size: 16,
                    color: colorScheme.outlineVariant,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
