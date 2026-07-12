import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/theme/app_spacing.dart';
import '../providers/canvas_providers.dart';
import '../providers/tool_providers.dart';

/// Expandable color picker panel.
///
/// Shows a curated grid of 12 ink colors with selection indicator. Slides
/// up from the toolbar with a smooth spring animation.
class ColorPickerPanel extends ConsumerWidget {
  const ColorPickerPanel({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isVisible = ref.watch(isColorPickerVisibleProvider);
    final selectedColor = ref.watch(selectedColorProvider);
    final colors = ref.watch(availableColorsProvider);
    final colorScheme = context.colorScheme;

    return AnimatedSlide(
      offset: isVisible ? Offset.zero : const Offset(0, 1),
      duration: AppConstants.durationMedium,
      curve: AppConstants.springCurve,
      child: AnimatedOpacity(
        opacity: isVisible ? 1.0 : 0.0,
        duration: AppConstants.durationFast,
        child: IgnorePointer(
          ignoring: !isVisible,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLowest
                      .withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: colorScheme.outlineVariant),
                  boxShadow: AppShadows.toolbar,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header.
                    Padding(
                      padding:
                          const EdgeInsets.only(bottom: AppSpacing.sm),
                      child: Text(
                        'INK COLOR',
                        style:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                  letterSpacing: 2,
                                ),
                      ),
                    ),

                    // Color grid.
                    Wrap(
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.sm,
                      children: colors.map((color) {
                        final isSelected = selectedColor == color;
                        return GestureDetector(
                          onTap: () {
                            ref.read(selectedColorProvider.notifier).state =
                                color;
                            ref
                                .read(isColorPickerVisibleProvider.notifier)
                                .state = false;
                          },
                          child: AnimatedContainer(
                            duration: AppConstants.durationFast,
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: color,
                              shape: BoxShape.circle,
                              border: isSelected
                                  ? Border.all(
                                      color: colorScheme.onSurface,
                                      width: 2.5,
                                    )
                                  : Border.all(
                                      color: colorScheme.outlineVariant
                                          .withValues(alpha: 0.3),
                                    ),
                              boxShadow: isSelected
                                  ? [
                                      BoxShadow(
                                        color:
                                            color.withValues(alpha: 0.4),
                                        blurRadius: 6,
                                      ),
                                    ]
                                  : null,
                            ),
                            child: isSelected
                                ? Icon(
                                    Icons.check,
                                    size: 16,
                                    color: _contrastColor(color),
                                  )
                                : null,
                          ),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Returns white or black depending on luminance for check icon.
  Color _contrastColor(Color color) {
    return color.computeLuminance() > 0.5 ? Colors.black : Colors.white;
  }
}
