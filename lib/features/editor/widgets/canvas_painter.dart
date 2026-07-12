import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../domain/editor_tool.dart';
import '../domain/stroke.dart';
import '../domain/stroke_point.dart';

/// Paints completed strokes on the canvas.
///
/// Each stroke is rendered according to its tool type:
/// - Pen: smooth solid bezier path
/// - Pencil: textured, slightly translucent path
/// - Highlighter: wide, very translucent overlay
class StrokePainter extends CustomPainter {
  const StrokePainter({required this.strokes});

  final List<Stroke> strokes;

  @override
  void paint(Canvas canvas, Size size) {
    for (final stroke in strokes) {
      if (stroke.points.isEmpty) continue;
      _paintStroke(canvas, stroke);
    }
  }

  void _paintStroke(Canvas canvas, Stroke stroke) {
    final paint = Paint()
      ..color = stroke.color.withValues(alpha: stroke.opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke.strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    // Highlighter uses flat cap for marker-like appearance.
    if (stroke.tool == EditorTool.highlighter) {
      paint
        ..strokeCap = StrokeCap.butt
        ..blendMode = ui.BlendMode.multiply;
    }

    // Pencil uses slightly reduced alpha for sketchy feel.
    if (stroke.tool == EditorTool.pencil) {
      paint.color = stroke.color.withValues(alpha: stroke.opacity * 0.9);
    }

    if (stroke.points.length == 1) {
      // Single tap — draw a dot.
      final p = stroke.points.first;
      canvas.drawCircle(
        p.offset,
        stroke.strokeWidth / 2,
        paint..style = PaintingStyle.fill,
      );
      return;
    }

    final path = _buildSmoothPath(stroke.points);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant StrokePainter old) => strokes != old.strokes;
}

/// Paints the stroke currently being drawn for low-latency feedback.
class ActiveStrokePainter extends CustomPainter {
  const ActiveStrokePainter({required this.stroke});

  final Stroke? stroke;

  @override
  void paint(Canvas canvas, Size size) {
    if (stroke == null || stroke!.points.isEmpty) return;

    final s = stroke!;
    final paint = Paint()
      ..color = s.color.withValues(alpha: s.opacity)
      ..style = PaintingStyle.stroke
      ..strokeWidth = s.strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;

    if (s.tool == EditorTool.highlighter) {
      paint
        ..strokeCap = StrokeCap.butt
        ..blendMode = ui.BlendMode.multiply;
    }

    if (s.points.length == 1) {
      canvas.drawCircle(
        s.points.first.offset,
        s.strokeWidth / 2,
        paint..style = PaintingStyle.fill,
      );
      return;
    }

    final path = _buildSmoothPath(s.points);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant ActiveStrokePainter old) =>
      stroke != old.stroke ||
      (stroke != null &&
          old.stroke != null &&
          stroke!.points.length != old.stroke!.points.length);
}

/// Paints the eraser cursor indicator.
class EraserCursorPainter extends CustomPainter {
  const EraserCursorPainter({
    required this.position,
    required this.radius,
    required this.color,
  });

  final Offset? position;
  final double radius;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (position == null) return;

    final paint = Paint()
      ..color = color.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    canvas.drawCircle(position!, radius, paint);

    // Inner fill.
    final fillPaint = Paint()
      ..color = color.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(position!, radius, fillPaint);
  }

  @override
  bool shouldRepaint(covariant EraserCursorPainter old) =>
      position != old.position || radius != old.radius;
}

/// Builds a smooth bezier path through the given points.
Path _buildSmoothPath(List<StrokePoint> points) {
  final path = Path()..moveTo(points.first.x, points.first.y);

  if (points.length == 2) {
    path.lineTo(points.last.x, points.last.y);
    return path;
  }

  for (int i = 1; i < points.length - 1; i++) {
    final curr = points[i];
    final next = points[i + 1];

    // Midpoints for smooth Catmull-Rom style interpolation.
    final midX = (curr.x + next.x) / 2;
    final midY = (curr.y + next.y) / 2;

    path.quadraticBezierTo(curr.x, curr.y, midX, midY);
  }

  // Last segment.
  final last = points.last;
  path.lineTo(last.x, last.y);

  return path;
}
