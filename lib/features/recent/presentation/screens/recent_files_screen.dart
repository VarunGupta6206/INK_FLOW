import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/filter_chip_bar.dart';
import '../../../../shared/widgets/note_list_item.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../home/providers/home_providers.dart';
import '../../../notebooks/providers/notebook_providers.dart';

/// Recent files screen showing recently opened notes, recently edited,
/// and recently imported PDFs.
class RecentFilesScreen extends ConsumerStatefulWidget {
  const RecentFilesScreen({super.key});

  @override
  ConsumerState<RecentFilesScreen> createState() => _RecentFilesScreenState();
}

class _RecentFilesScreenState extends ConsumerState<RecentFilesScreen> {
  int _selectedFilter = 0;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final margin = ResponsiveUtils.horizontalMargin(context);

    final recentNotes = ref.watch(recentNotesProvider);
    final recentPdfs = ref.watch(recentPdfsProvider);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ─── Header ───
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin, AppSpacing.xl, margin, AppSpacing.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.history,
                        color: colorScheme.primary,
                        size: 28,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        'Recent',
                        style: AppTypography.headlineXl.copyWith(
                          color: colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  FilterChipBar(
                    labels: const ['All', 'Notes', 'PDFs'],
                    icons: const [
                      Icons.apps,
                      Icons.notes,
                      Icons.picture_as_pdf_outlined,
                    ],
                    selectedIndex: _selectedFilter,
                    onSelected: (i) =>
                        setState(() => _selectedFilter = i),
                  ),
                ],
              ),
            ),
          ),

          // ─── Recently Opened Notes ───
          if (_selectedFilter == 0 || _selectedFilter == 1) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  margin, AppSpacing.lg, margin, 0,
                ),
                child: const SectionHeader(
                  title: 'Recently Opened',
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: margin),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final note = recentNotes[index];
                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.sm,
                      ),
                      child: NoteListItem(
                        title: note.title,
                        subtitle:
                            '${_formatTimestamp(note.lastModified)} • ${note.preview}',
                      ),
                    );
                  },
                  childCount: recentNotes.length,
                ),
              ),
            ),
          ],

          // ─── Recently Imported PDFs ───
          if (_selectedFilter == 0 || _selectedFilter == 2) ...[
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  margin, AppSpacing.xl, margin, 0,
                ),
                child: const SectionHeader(
                  title: 'Recently Imported PDFs',
                ),
              ),
            ),
            SliverPadding(
              padding: EdgeInsets.symmetric(horizontal: margin),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final pdf = recentPdfs[index];
                    return Padding(
                      padding: const EdgeInsets.only(
                        bottom: AppSpacing.sm,
                      ),
                      child: _PdfRecentItem(
                        title: pdf.title,
                        date: DateFormat.MMMd().format(pdf.lastOpened),
                        color: Color(pdf.color),
                        colorScheme: colorScheme,
                      ),
                    );
                  },
                  childCount: recentPdfs.length,
                ),
              ),
            ),
          ],

          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }

  String _formatTimestamp(DateTime date) {
    final diff = DateTime.now().difference(date);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat.MMMd().format(date);
  }
}

class _PdfRecentItem extends StatelessWidget {
  const _PdfRecentItem({
    required this.title,
    required this.date,
    required this.color,
    required this.colorScheme,
  });

  final String title;
  final String date;
  final Color color;
  final ColorScheme colorScheme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLowest,
        border: Border.all(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              Icons.picture_as_pdf_outlined,
              size: 18,
              color: color,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              title,
              style: AppTypography.labelMd.copyWith(
                color: colorScheme.onSurface,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          Text(
            date,
            style: AppTypography.labelSm.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
