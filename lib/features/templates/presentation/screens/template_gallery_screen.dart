import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/utils/responsive_utils.dart';
import '../../../../shared/widgets/filter_chip_bar.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../home/providers/home_providers.dart';

/// Icon lookup for template string-based icon names.
IconData _iconFromName(String name) {
  const map = <String, IconData>{
    'edit_note': Icons.edit_note,
    'wb_sunny': Icons.wb_sunny,
    'event_note': Icons.event_note,
    'flag': Icons.flag,
    'gesture': Icons.gesture,
    'auto_stories': Icons.auto_stories,
  };
  return map[name] ?? Icons.article_outlined;
}

/// Premium template gallery with categories and preview cards.
class TemplateGalleryScreen extends ConsumerStatefulWidget {
  const TemplateGalleryScreen({super.key});

  @override
  ConsumerState<TemplateGalleryScreen> createState() =>
      _TemplateGalleryScreenState();
}

class _TemplateGalleryScreenState
    extends ConsumerState<TemplateGalleryScreen> {
  int _selectedCategory = 0;

  static const _categories = [
    'All',
    'Notes',
    'Journal',
    'Meeting',
    'Study',
    'Grid',
  ];

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final margin = ResponsiveUtils.horizontalMargin(context);
    final columns = ResponsiveUtils.notebookGridColumns(context);
    final templates = ref.watch(templatesProvider);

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
                  Text(
                    'Templates',
                    style: AppTypography.headlineXl.copyWith(
                      color: colorScheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    'Start with a ready-made layout.',
                    style: AppTypography.bodyMd.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  FilterChipBar(
                    labels: _categories,
                    icons: const [
                      Icons.apps,
                      Icons.notes,
                      Icons.menu_book,
                      Icons.event_note,
                      Icons.school_outlined,
                      Icons.grid_4x4,
                    ],
                    selectedIndex: _selectedCategory,
                    onSelected: (i) =>
                        setState(() => _selectedCategory = i),
                  ),
                ],
              ),
            ),
          ),

          // ─── Built-in templates ───
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin, AppSpacing.lg, margin, 0,
              ),
              child: const SectionHeader(title: 'Built-in'),
            ),
          ),

          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: margin),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final t = templates[index];
                  return _TemplatePreviewCard(
                    title: t.title,
                    subtitle: t.subtitle,
                    icon: _iconFromName(t.icon),
                    color: Color(t.color),
                  );
                },
                childCount: templates.length,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisSpacing: AppSpacing.gutter,
                crossAxisSpacing: AppSpacing.gutter,
                childAspectRatio: 0.85,
              ),
            ),
          ),

          // ─── Special templates ───
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                margin, AppSpacing.xl, margin, 0,
              ),
              child: const SectionHeader(title: 'Specialized'),
            ),
          ),

          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: margin),
            sliver: SliverGrid(
              delegate: SliverChildListDelegate([
                const _TemplatePreviewCard(
                  title: 'Cornell Notes',
                  subtitle: 'Structured note-taking method.',
                  icon: Icons.view_column_outlined,
                  color: Color(0xFF2C3E50),
                ),
                const _TemplatePreviewCard(
                  title: 'Dot Grid',
                  subtitle: 'For sketches and diagrams.',
                  icon: Icons.grid_on,
                  color: Color(0xFF3A3D3E),
                ),
              ]),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: columns,
                mainAxisSpacing: AppSpacing.gutter,
                crossAxisSpacing: AppSpacing.gutter,
                childAspectRatio: 0.85,
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 120)),
        ],
      ),
    );
  }
}

/// Template preview card with pattern mockup, icon, title, and subtitle.
class _TemplatePreviewCard extends StatefulWidget {
  const _TemplatePreviewCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;

  @override
  State<_TemplatePreviewCard> createState() => _TemplatePreviewCardState();
}

class _TemplatePreviewCardState extends State<_TemplatePreviewCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: () {},
        child: AnimatedContainer(
          duration: AppConstants.durationMedium,
          curve: AppConstants.springCurve,
          transform: _isHovered
              ? (Matrix4.identity()..translateByDouble(0.0, -2.0, 0.0, 1.0))
              : Matrix4.identity(),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLowest,
            border: Border.all(color: colorScheme.outlineVariant),
            borderRadius: BorderRadius.circular(12),
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Preview area with ruled lines
              Expanded(
                flex: 3,
                child: Container(
                  width: double.infinity,
                  color: _isHovered
                      ? colorScheme.surfaceContainerHigh
                      : colorScheme.surfaceContainerLow,
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(
                        widget.icon,
                        size: 28,
                        color: widget.color.withValues(alpha: 0.7),
                      ),
                      const Spacer(),
                      // Ruled lines
                      ...List.generate(3, (i) {
                        return Padding(
                          padding: const EdgeInsets.only(
                            bottom: 6,
                          ),
                          child: Container(
                            height: 1,
                            width: double.infinity,
                            color: colorScheme.outlineVariant
                                .withValues(alpha: 0.3),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),

              // Title area
              Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: AppTypography.labelMd.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.subtitle,
                      style: AppTypography.labelSm.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
