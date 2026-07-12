import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/constants/app_constants.dart';
import '../domain/editor_command.dart';
import '../domain/editor_tool.dart';
import '../domain/stroke.dart';
import '../domain/stroke_point.dart';
import '../providers/canvas_providers.dart';
import '../providers/command_providers.dart';
import '../providers/page_providers.dart';
import '../providers/tool_providers.dart';
import 'canvas_painter.dart';
import 'paper_background.dart';

const _uuid = Uuid();

/// The main drawing canvas with pan/zoom support and stroke capture.
///
/// Wraps an [InteractiveViewer] containing layered [CustomPaint] widgets
/// for background, completed strokes, and the active stroke. Uses
/// [RepaintBoundary] to isolate canvas repaints from toolbar/UI.
class EditorCanvas extends ConsumerStatefulWidget {
  const EditorCanvas({super.key});

  @override
  ConsumerState<EditorCanvas> createState() => _EditorCanvasState();
}

class _EditorCanvasState extends ConsumerState<EditorCanvas> {
  Offset? _eraserPosition;
  final Set<String> _erasedStrokeIds = {};

  @override
  Widget build(BuildContext context) {
    final page = ref.watch(currentPageProvider);
    final activeStroke = ref.watch(activeStrokeProvider);
    final toolState = ref.watch(activeToolPropertiesProvider);
    final colorScheme = Theme.of(context).colorScheme;

    if (page == null) {
      return const Center(child: CircularProgressIndicator());
    }

    return RepaintBoundary(
      child: InteractiveViewer(
        minScale: AppConstants.canvasMinScale,
        maxScale: AppConstants.canvasMaxScale,
        constrained: false,
        panEnabled: !toolState.isDrawing &&
            toolState.tool != EditorTool.eraser,
        scaleEnabled: !toolState.isDrawing &&
            toolState.tool != EditorTool.eraser,
        onInteractionUpdate: (details) {
          ref.read(canvasTransformProvider.notifier).state =
              details.focalPoint != Offset.zero
                  ? Matrix4.identity()
                  : Matrix4.identity();
        },
        child: SizedBox(
          width: AppConstants.canvasWidth,
          height: AppConstants.canvasHeight,
          child: GestureDetector(
            onPanStart: _onPanStart,
            onPanUpdate: _onPanUpdate,
            onPanEnd: _onPanEnd,
            behavior: HitTestBehavior.opaque,
            child: Stack(
              children: [
                // Background pattern.
                PaperBackground(background: page.background),

                // Completed strokes.
                RepaintBoundary(
                  child: CustomPaint(
                    painter: StrokePainter(strokes: page.strokes),
                    size: Size.infinite,
                  ),
                ),

                // Active stroke (in-progress drawing).
                if (activeStroke != null)
                  RepaintBoundary(
                    child: CustomPaint(
                      painter: ActiveStrokePainter(stroke: activeStroke),
                      size: Size.infinite,
                    ),
                  ),

                // Eraser cursor.
                if (toolState.tool == EditorTool.eraser &&
                    _eraserPosition != null)
                  CustomPaint(
                    painter: EraserCursorPainter(
                      position: _eraserPosition,
                      radius: toolState.thickness / 2,
                      color: colorScheme.onSurface,
                    ),
                    size: Size.infinite,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onPanStart(DragStartDetails details) {
    final tool = ref.read(activeToolPropertiesProvider);

    if (tool.tool == EditorTool.eraser) {
      _erasedStrokeIds.clear();
      _handleErase(details.localPosition);
      return;
    }

    if (!tool.isDrawing) return;

    final point = StrokePoint(
      x: details.localPosition.dx,
      y: details.localPosition.dy,
      timestamp: DateTime.now().millisecondsSinceEpoch,
    );

    ref.read(activeStrokeProvider.notifier).state = Stroke(
      id: _uuid.v4(),
      points: [point],
      color: tool.color,
      strokeWidth: tool.thickness,
      tool: tool.tool,
      opacity: tool.opacity,
    );

    // Enter focus mode.
    ref.read(isFocusModeProvider.notifier).state = true;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    final tool = ref.read(activeToolPropertiesProvider);

    if (tool.tool == EditorTool.eraser) {
      _handleErase(details.localPosition);
      return;
    }

    if (!tool.isDrawing) return;

    final current = ref.read(activeStrokeProvider);
    if (current == null) return;

    final point = StrokePoint(
      x: details.localPosition.dx,
      y: details.localPosition.dy,
      timestamp: DateTime.now().millisecondsSinceEpoch,
    );

    ref.read(activeStrokeProvider.notifier).state = current.copyWith(
      points: [...current.points, point],
    );
  }

  void _onPanEnd(DragEndDetails details) {
    final tool = ref.read(activeToolPropertiesProvider);

    if (tool.tool == EditorTool.eraser) {
      _finalizeErase();
      return;
    }

    if (!tool.isDrawing) return;

    final stroke = ref.read(activeStrokeProvider);
    final page = ref.read(currentPageProvider);
    if (stroke == null || page == null) return;

    // Commit the stroke via command pattern.
    ref.read(commandStackProvider.notifier).execute(
          AddStrokeCommand(pageId: page.id, stroke: stroke),
        );

    ref.read(activeStrokeProvider.notifier).state = null;

    // Exit focus mode after a delay.
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        ref.read(isFocusModeProvider.notifier).state = false;
      }
    });
  }

  void _handleErase(Offset position) {
    setState(() => _eraserPosition = position);

    final page = ref.read(currentPageProvider);
    final tool = ref.read(activeToolPropertiesProvider);
    if (page == null) return;

    for (final stroke in page.strokes) {
      if (_erasedStrokeIds.contains(stroke.id)) continue;
      if (stroke.hitTest(position, tool.thickness / 2)) {
        _erasedStrokeIds.add(stroke.id);
      }
    }
  }

  void _finalizeErase() {
    final page = ref.read(currentPageProvider);
    if (page == null || _erasedStrokeIds.isEmpty) {
      setState(() => _eraserPosition = null);
      return;
    }

    final erasedStrokes = page.strokes
        .where((s) => _erasedStrokeIds.contains(s.id))
        .toList();

    if (erasedStrokes.isNotEmpty) {
      ref.read(commandStackProvider.notifier).execute(
            EraseMultipleStrokesCommand(
              pageId: page.id,
              strokes: erasedStrokes,
            ),
          );
    }

    _erasedStrokeIds.clear();
    setState(() => _eraserPosition = null);
  }
}
