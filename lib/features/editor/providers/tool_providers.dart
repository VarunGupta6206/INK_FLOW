import 'dart:ui';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/theme/app_colors.dart';
import '../domain/editor_tool.dart';

/// Currently selected editor tool.
final selectedToolProvider = StateProvider.autoDispose<EditorTool>(
  (ref) => EditorTool.pen,
);

/// Currently selected ink color.
final selectedColorProvider = StateProvider.autoDispose<Color>(
  (ref) => AppColors.inkDeepNavy,
);

/// Current stroke thickness.
final strokeThicknessProvider = StateProvider.autoDispose<double>((ref) {
  final tool = ref.watch(selectedToolProvider);
  return editorToolProperties[tool]?.defaultThickness ?? 2.0;
});

/// Curated palette of 12 ink colors for the editor.
final availableColorsProvider = Provider<List<Color>>((ref) {
  return AppColors.editorPalette;
});

/// Derived: combined tool properties with current user selections.
final activeToolPropertiesProvider = Provider.autoDispose<ActiveToolState>(
  (ref) {
    final tool = ref.watch(selectedToolProvider);
    final color = ref.watch(selectedColorProvider);
    final thickness = ref.watch(strokeThicknessProvider);
    final props = editorToolProperties[tool]!;

    return ActiveToolState(
      tool: tool,
      color: color,
      thickness: thickness,
      opacity: props.opacity,
      strokeStyle: props.strokeStyle,
      isDrawing: props.isDrawingTool,
    );
  },
);

/// Snapshot of the active tool configuration.
class ActiveToolState {
  const ActiveToolState({
    required this.tool,
    required this.color,
    required this.thickness,
    required this.opacity,
    required this.strokeStyle,
    required this.isDrawing,
  });

  final EditorTool tool;
  final Color color;
  final double thickness;
  final double opacity;
  final StrokeStyle strokeStyle;
  final bool isDrawing;
}
