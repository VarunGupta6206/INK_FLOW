import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/ghost_outline_container.dart';
import '../../notebooks/providers/notebook_providers.dart';

/// Statistics cards showing notebook, note, and favorites counts.
class StatisticsCard extends ConsumerWidget {
  const StatisticsCard({super.key, required this.margin});

  final double margin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notebooks = ref.watch(allNotebooksProvider);
    final notes = ref.watch(allNotesProvider);
    final favoriteNotebooks = ref.watch(favoriteNotebooksProvider);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: margin),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth > 500;
          final items = [
            _StatItem(
              icon: Icons.menu_book_outlined,
              label: 'Notebooks',
              value: '${notebooks.length}',
            ),
            _StatItem(
              icon: Icons.notes_outlined,
              label: 'Notes',
              value: '${notes.length}',
            ),
            _StatItem(
              icon: Icons.star_outline_rounded,
              label: 'Favorites',
              value: '${favoriteNotebooks.length}',
            ),
          ];

          if (isWide) {
            return Row(
              children: items
                  .map(
                    (item) => Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.xs,
                        ),
                        child: item,
                      ),
                    ),
                  )
                  .toList(),
            );
          }
          return Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: items,
          );
        },
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return GhostOutlineContainer(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Icon(icon, size: 20, color: colorScheme.primary),
          const SizedBox(width: AppSpacing.sm),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: AppTypography.headlineMd.copyWith(
                  color: colorScheme.onSurface,
                ),
              ),
              Text(
                label,
                style: AppTypography.labelSm.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
