import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/theme/app_spacing.dart';
import '../providers/canvas_providers.dart';
import '../providers/tool_providers.dart';

/// Popup slider for selecting stroke thickness.
///
/// Displays a horizontal slider with a live-preview circle that reflects
/// the current thickness. Animates in from below the toolbar.
class ThicknessSlider extends ConsumerWidget {
  const ThicknessSlider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isVisible = ref.watch(isThicknessSliderVisibleProvider);
    final thickness = ref.watch(strokeThicknessProvider);
    final selectedColor = ref.watch(selectedColorProvider);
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
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.md,
                ),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLowest
                      .withValues(alpha: 0.92),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: colorScheme.outlineVariant),
                  boxShadow: AppShadows.toolbar,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Live preview circle.
                    Container(
                      width: 32,
                      height: 32,
                      alignment: Alignment.center,
                      child: AnimatedContainer(
                        duration: AppConstants.durationFast,
                        width: thickness.clamp(4, 24),
                        height: thickness.clamp(4, 24),
                        decoration: BoxDecoration(
                          color: selectedColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),

                    // Slider.
                    SizedBox(
                      width: 180,
                      child: SliderTheme(
                        data: SliderThemeData(
                          activeTrackColor: colorScheme.primary,
                          inactiveTrackColor:
                              colorScheme.outlineVariant.withValues(alpha: 0.3),
                          thumbColor: colorScheme.primary,
                          overlayColor:
                              colorScheme.primary.withValues(alpha: 0.1),
                          trackHeight: 3,
                          thumbShape: const RoundSliderThumbShape(
                            enabledThumbRadius: 7,
                          ),
                        ),
                        child: Slider(
                          value: thickness,
                          min: AppConstants.minStrokeThickness,
                          max: AppConstants.maxStrokeThickness,
                          onChanged: (value) {
                            ref.read(strokeThicknessProvider.notifier).state =
                                value;
                          },
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),

                    // Value label.
                    SizedBox(
                      width: 36,
                      child: Text(
                        '${thickness.round()}pt',
                        style:
                            Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: colorScheme.onSurfaceVariant,
                                ),
                        textAlign: TextAlign.center,
                      ),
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
}
