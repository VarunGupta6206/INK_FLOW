import 'package:flutter/material.dart';

/// Visual rendering style for each tool type.
enum StrokeStyle {
  /// Smooth, opaque ink line (pen).
  solid,

  /// Slightly textured, semi-opaque line (pencil).
  textured,

  /// Wide, translucent overlay (highlighter).
  translucent,
}

/// Available drawing tools in the InkFlow editor.
enum EditorTool {
  pen,
  pencil,
  highlighter,
  eraser,
  lasso,
  shapes,
  text,
  image,
}

/// Static properties for each [EditorTool].
@immutable
class EditorToolProperties {
  const EditorToolProperties({
    required this.tool,
    required this.icon,
    required this.label,
    required this.defaultThickness,
    required this.opacity,
    required this.strokeStyle,
  });

  final EditorTool tool;
  final IconData icon;
  final String label;
  final double defaultThickness;
  final double opacity;
  final StrokeStyle strokeStyle;

  /// Whether this tool produces drawable strokes on the canvas.
  bool get isDrawingTool =>
      tool == EditorTool.pen ||
      tool == EditorTool.pencil ||
      tool == EditorTool.highlighter;
}

/// Lookup table for tool properties.
const Map<EditorTool, EditorToolProperties> editorToolProperties = {
  EditorTool.pen: EditorToolProperties(
    tool: EditorTool.pen,
    icon: Icons.edit,
    label: 'Pen',
    defaultThickness: 2.0,
    opacity: 1.0,
    strokeStyle: StrokeStyle.solid,
  ),
  EditorTool.pencil: EditorToolProperties(
    tool: EditorTool.pencil,
    icon: Icons.draw,
    label: 'Pencil',
    defaultThickness: 1.5,
    opacity: 0.85,
    strokeStyle: StrokeStyle.textured,
  ),
  EditorTool.highlighter: EditorToolProperties(
    tool: EditorTool.highlighter,
    icon: Icons.highlight,
    label: 'Highlighter',
    defaultThickness: 12.0,
    opacity: 0.35,
    strokeStyle: StrokeStyle.translucent,
  ),
  EditorTool.eraser: EditorToolProperties(
    tool: EditorTool.eraser,
    icon: Icons.auto_fix_off,
    label: 'Eraser',
    defaultThickness: 16.0,
    opacity: 1.0,
    strokeStyle: StrokeStyle.solid,
  ),
  EditorTool.lasso: EditorToolProperties(
    tool: EditorTool.lasso,
    icon: Icons.gesture,
    label: 'Lasso',
    defaultThickness: 1.0,
    opacity: 1.0,
    strokeStyle: StrokeStyle.solid,
  ),
  EditorTool.shapes: EditorToolProperties(
    tool: EditorTool.shapes,
    icon: Icons.crop_square,
    label: 'Shapes',
    defaultThickness: 2.0,
    opacity: 1.0,
    strokeStyle: StrokeStyle.solid,
  ),
  EditorTool.text: EditorToolProperties(
    tool: EditorTool.text,
    icon: Icons.text_fields,
    label: 'Text',
    defaultThickness: 1.0,
    opacity: 1.0,
    strokeStyle: StrokeStyle.solid,
  ),
  EditorTool.image: EditorToolProperties(
    tool: EditorTool.image,
    icon: Icons.image_outlined,
    label: 'Image',
    defaultThickness: 1.0,
    opacity: 1.0,
    strokeStyle: StrokeStyle.solid,
  ),
};
