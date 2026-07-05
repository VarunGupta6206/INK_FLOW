import 'package:flutter/material.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../providers/search_providers.dart';

/// Suggested searches shown as tappable chips in the search empty state.
class SuggestedSearchesSection extends StatelessWidget {
  const SuggestedSearchesSection({
    super.key,
    required this.onTapSuggestion,
  });

  final ValueChanged<String> onTapSuggestion;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'SUGGESTED',
          style: AppTypography.labelMd.copyWith(
            color: colorScheme.onSurfaceVariant,
            letterSpacing: 2,
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: suggestedSearches.map((term) {
            return ActionChip(
              label: Text(
                term,
                style: AppTypography.labelMd.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              avatar: Icon(
                Icons.trending_up,
                size: 16,
                color: colorScheme.primary,
              ),
              backgroundColor: colorScheme.surfaceContainerLowest,
              side: BorderSide(color: colorScheme.outlineVariant),
              shape: const StadiumBorder(),
              onPressed: () => onTapSuggestion(term),
            );
          }).toList(),
        ),
      ],
    );
  }
}
