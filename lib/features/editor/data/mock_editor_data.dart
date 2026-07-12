import 'dart:ui';

import '../domain/editor_document.dart';
import '../domain/editor_page.dart';
import '../domain/editor_tool.dart';
import '../domain/stroke.dart';
import '../domain/stroke_point.dart';

/// Mock editor documents pre-populated with sample strokes.
///
/// Provides realistic demo content so the editor has visible ink when
/// opened for the first time. Each document maps to an existing notebook
/// via [notebookId].
abstract final class MockEditorData {
  /// Generate a default document for any notebook that lacks one.
  static EditorDocument createDefaultDocument({
    required String notebookId,
    required String title,
  }) {
    final now = DateTime.now();
    return EditorDocument(
      id: 'doc-$notebookId',
      notebookId: notebookId,
      title: title,
      pages: [
        EditorPage(
          id: 'page-$notebookId-1',
          strokes: _sampleStrokes('page-$notebookId-1'),
          background: PageBackground.dotted,
          sortOrder: 0,
          createdAt: now,
        ),
        EditorPage(
          id: 'page-$notebookId-2',
          strokes: const [],
          background: PageBackground.ruled,
          sortOrder: 1,
          createdAt: now,
        ),
        EditorPage(
          id: 'page-$notebookId-3',
          strokes: const [],
          background: PageBackground.grid,
          sortOrder: 2,
          createdAt: now,
        ),
      ],
      lastModified: now,
    );
  }

  /// Generates a few sample pen strokes for demonstration.
  static List<Stroke> _sampleStrokes(String pageId) {
    return [
      // A gentle curved line (pen stroke).
      Stroke(
        id: '$pageId-stroke-1',
        points: _curvePoints(
          startX: 80,
          startY: 200,
          endX: 500,
          endY: 220,
          controlY: 140,
          count: 40,
        ),
        color: const Color(0xFF162839),
        strokeWidth: 2.0,
        tool: EditorTool.pen,
        opacity: 1.0,
      ),
      // A second curved line.
      Stroke(
        id: '$pageId-stroke-2',
        points: _curvePoints(
          startX: 100,
          startY: 320,
          endX: 480,
          endY: 340,
          controlY: 280,
          count: 35,
        ),
        color: const Color(0xFF162839),
        strokeWidth: 1.5,
        tool: EditorTool.pencil,
        opacity: 0.85,
      ),
      // A highlighter swipe.
      Stroke(
        id: '$pageId-stroke-3',
        points: _curvePoints(
          startX: 90,
          startY: 190,
          endX: 350,
          endY: 195,
          controlY: 185,
          count: 25,
        ),
        color: const Color(0xFFFED65B),
        strokeWidth: 14.0,
        tool: EditorTool.highlighter,
        opacity: 0.35,
      ),
    ];
  }

  /// Generates points along a quadratic bezier curve.
  static List<StrokePoint> _curvePoints({
    required double startX,
    required double startY,
    required double endX,
    required double endY,
    required double controlY,
    required int count,
  }) {
    final midX = (startX + endX) / 2;
    final points = <StrokePoint>[];

    for (int i = 0; i <= count; i++) {
      final t = i / count;
      final oneMinusT = 1 - t;
      final x = oneMinusT * oneMinusT * startX +
          2 * oneMinusT * t * midX +
          t * t * endX;
      final y = oneMinusT * oneMinusT * startY +
          2 * oneMinusT * t * controlY +
          t * t * endY;
      points.add(StrokePoint(x: x, y: y));
    }

    return points;
  }
}
