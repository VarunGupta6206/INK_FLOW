import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_shadows.dart';
import '../../../../core/theme/app_spacing.dart';
import '../providers/canvas_providers.dart';
import '../providers/command_providers.dart';
import '../providers/tool_providers.dart';
import 'tool_picker.dart';

/// Premium floating toolbar at the bottom of the editor.
///
/// Contains tool selection, color swatch, thickness indicator, undo/redo
/// buttons, and a more options trigger. Uses frosted glass (backdrop blur)
/// matching the existing InkFlow aesthetic.
class EditorToolbar extends ConsumerWidget {
  const EditorToolbar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = context.colorScheme;
    final selectedColor = ref.watch(selectedColorProvider);
    final thickness = ref.watch(strokeThicknessProvider);
    final canUndo = ref.watch(canUndoProvider);
    final canRedo = ref.watch(canRedoProvider);

    return ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLowest.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: colorScheme.outlineVariant),
            boxShadow: AppShadows.toolbar,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              // ─── Tool picker ───
              const ToolPicker(),

              // ─── Divider ───
              _divider(colorScheme),

              // ─── Color swatch ───
              GestureDetector(
                onTap: () {
                  final current = ref.read(isColorPickerVisibleProvider);
                  ref.read(isColorPickerVisibleProvider.notifier).state =
                      !current;
                  // Close thickness if open.
                  ref.read(isThicknessSliderVisibleProvider.notifier).state =
                      false;
                },
                child: AnimatedContainer(
                  duration: AppConstants.durationFast,
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: selectedColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: colorScheme.outlineVariant,
                      width: 2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: selectedColor.withValues(alpha: 0.3),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),

              // ─── Thickness indicator ───
              GestureDetector(
                onTap: () {
                  final current = ref.read(isThicknessSliderVisibleProvider);
                  ref.read(isThicknessSliderVisibleProvider.notifier).state =
                      !current;
                  // Close color picker if open.
                  ref.read(isColorPickerVisibleProvider.notifier).state = false;
                },
                child: Container(
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  child: AnimatedContainer(
                    duration: AppConstants.durationFast,
                    width: thickness.clamp(4, 20),
                    height: thickness.clamp(4, 20),
                    decoration: BoxDecoration(
                      color: colorScheme.onSurfaceVariant,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),

              // ─── Divider ───
              _divider(colorScheme),

              // ─── Undo ───
              _actionButton(
                icon: Icons.undo,
                enabled: canUndo,
                colorScheme: colorScheme,
                onTap: () =>
                    ref.read(commandStackProvider.notifier).undo(),
              ),

              // ─── Redo ───
              _actionButton(
                icon: Icons.redo,
                enabled: canRedo,
                colorScheme: colorScheme,
                onTap: () =>
                    ref.read(commandStackProvider.notifier).redo(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _divider(ColorScheme colorScheme) {
    return Container(
      width: 1,
      height: 24,
      margin: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
      color: colorScheme.outlineVariant,
    );
  }

  Widget _actionButton({
    required IconData icon,
    required bool enabled,
    required ColorScheme colorScheme,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: enabled ? onTap : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: AnimatedOpacity(
          opacity: enabled ? 1.0 : 0.3,
          duration: AppConstants.durationFast,
          child: Icon(
            icon,
            size: 22,
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
