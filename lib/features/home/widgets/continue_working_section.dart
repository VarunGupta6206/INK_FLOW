import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../shared/widgets/file_card.dart';
import '../../../shared/widgets/section_header.dart';
import '../../notebooks/providers/notebook_providers.dart';

/// "Continue Working" horizontal carousel of recently modified notes.
class ContinueWorkingSection extends ConsumerWidget {
  const ContinueWorkingSection({super.key, required this.margin});

  final double margin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recentNotes = ref.watch(recentNotesProvider);
    final colorScheme = Theme.of(context).colorScheme;

    if (recentNotes.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: margin),
          child: const SectionHeader(
            title: 'Continue Working',
            actionLabel: 'View All',
          ),
        ),
        SizedBox(
          height: AppConstants.fileCardHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: margin),
            physics: const BouncingScrollPhysics(),
            itemCount: recentNotes.length,
            separatorBuilder: (_, __) =>
                const SizedBox(width: AppSpacing.lg),
            itemBuilder: (context, index) {
              final note = recentNotes[index];
              return FileCard(
                title: note.title,
                subtitle: note.preview,
                icon: Icons.description_outlined,
                iconColor: colorScheme.primary,
                timestamp: _formatTimestamp(note.lastModified),
              );
            },
          ),
        ),
      ],
    );
  }

  String _formatTimestamp(DateTime date) {
    final now = DateTime.now();
    final diff = now.difference(date);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat.MMMd().format(date);
  }
}
