import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_typography.dart';
import '../../../shared/widgets/section_header.dart';
import '../providers/home_providers.dart';

/// Recent PDFs section on the home dashboard — vertical list of PDF items.
class RecentPdfsSection extends ConsumerWidget {
  const RecentPdfsSection({super.key, required this.margin});

  final double margin;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pdfs = ref.watch(recentPdfsProvider);
    final colorScheme = context.colorScheme;

    if (pdfs.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: margin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Recent PDFs'),
          ...pdfs.map(
            (pdf) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: _PdfListTile(
                title: pdf.title,
                date: DateFormat.MMMd().format(pdf.lastOpened),
                color: Color(pdf.color),
                colorScheme: colorScheme,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PdfListTile extends StatefulWidget {
  const _PdfListTile({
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
  State<_PdfListTile> createState() => _PdfListTileState();
}

class _PdfListTileState extends State<_PdfListTile> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final cs = widget.colorScheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: _isHovered
              ? cs.surfaceContainerLow
              : cs.surfaceContainerLowest,
          border: Border.all(color: cs.outlineVariant),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: widget.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(
                Icons.picture_as_pdf_outlined,
                size: 18,
                color: widget.color,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                widget.title,
                style: AppTypography.labelMd.copyWith(
                  color: cs.onSurface,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text(
              widget.date,
              style: AppTypography.labelSm.copyWith(
                color: cs.onSurfaceVariant,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Icon(
              Icons.arrow_forward_ios,
              size: 14,
              color: _isHovered ? cs.primary : cs.outlineVariant,
            ),
          ],
        ),
      ),
    );
  }
}
