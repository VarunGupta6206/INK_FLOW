import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../domain/editor_tool.dart';
import '../providers/tool_providers.dart';

/// Horizontal row of tool selection buttons in the floating toolbar.
///
/// Each tool shows an animated selection state with primary color fill
/// and subtle scale spring. Only drawing tools (pen, pencil, highlighter)
/// and eraser are shown in the main row; lasso, shapes, text, and image
/// are in a secondary overflow.
class ToolPicker extends ConsumerWidget {
  const ToolPicker({super.key});

  /// Tools displayed in the main toolbar row.
  static const _primaryTools = [
    EditorTool.pen,
    EditorTool.pencil,
    EditorTool.highlighter,
    EditorTool.eraser,
    EditorTool.lasso,
    EditorTool.text,
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedTool = ref.watch(selectedToolProvider);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: _primaryTools.map((tool) {
        final props = editorToolProperties[tool]!;
        final isSelected = selectedTool == tool;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: _ToolButton(
            icon: props.icon,
            label: props.label,
            isSelected: isSelected,
            onTap: () {
              ref.read(selectedToolProvider.notifier).state = tool;
              // Reset thickness to tool default on switch.
              ref.read(strokeThicknessProvider.notifier).state =
                  props.defaultThickness;
            },
          ),
        );
      }).toList(),
    );
  }
}

/// Individual tool button with animated selection state.
class _ToolButton extends StatelessWidget {
  const _ToolButton({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Tooltip(
      message: label,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: AppConstants.durationFast,
          curve: Curves.easeInOut,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isSelected ? colorScheme.primary : Colors.transparent,
            shape: BoxShape.circle,
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: colorScheme.primary.withValues(alpha: 0.25),
                      blurRadius: 8,
                    ),
                  ]
                : null,
          ),
          child: AnimatedScale(
            scale: isSelected ? 0.92 : 1.0,
            duration: AppConstants.durationFast,
            curve: AppConstants.subtleSpring,
            child: Icon(
              icon,
              size: 22,
              color: isSelected
                  ? colorScheme.onPrimary
                  : colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ),
    );
  }
}
