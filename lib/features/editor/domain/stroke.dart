import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/foundation.dart';

import 'editor_tool.dart';
import 'stroke_point.dart';

/// An immutable stroke drawn on the editor canvas.
///
/// A stroke is a sequence of [StrokePoint]s rendered with a particular
/// color, width, and tool-specific style. The [id] enables identity-based
/// undo/redo and eraser hit-testing.
@immutable
class Stroke {
  const Stroke({
    required this.id,
    required this.points,
    required this.color,
    required this.strokeWidth,
    required this.tool,
    required this.opacity,
  });

  /// Unique identifier for this stroke.
  final String id;

  /// Ordered list of points forming the stroke path.
  final List<StrokePoint> points;

  /// Stroke color (ink color).
  final Color color;

  /// Stroke thickness in logical pixels.
  final double strokeWidth;

  /// Tool used to create this stroke.
  final EditorTool tool;

  /// Opacity from 0.0 to 1.0.
  final double opacity;

  /// Returns the axis-aligned bounding rectangle of all points,
  /// expanded by [strokeWidth] for accurate hit-testing.
  Rect get boundingBox {
    if (points.isEmpty) return Rect.zero;

    double minX = double.infinity;
    double minY = double.infinity;
    double maxX = double.negativeInfinity;
    double maxY = double.negativeInfinity;

    for (final p in points) {
      minX = math.min(minX, p.x);
      minY = math.min(minY, p.y);
      maxX = math.max(maxX, p.x);
      maxY = math.max(maxY, p.y);
    }

    final half = strokeWidth / 2;
    return Rect.fromLTRB(minX - half, minY - half, maxX + half, maxY + half);
  }

  /// Whether the given [point] is within eraser reach of any segment.
  bool hitTest(Offset point, double eraserRadius) {
    if (!boundingBox.inflate(eraserRadius).contains(point)) return false;

    for (int i = 0; i < points.length - 1; i++) {
      final a = points[i].offset;
      final b = points[i + 1].offset;
      if (_distanceToSegment(point, a, b) <= eraserRadius + strokeWidth / 2) {
        return true;
      }
    }

    // Single-point stroke (tap).
    if (points.length == 1) {
      return (points.first.offset - point).distance <=
          eraserRadius + strokeWidth / 2;
    }

    return false;
  }

  Stroke copyWith({
    String? id,
    List<StrokePoint>? points,
    Color? color,
    double? strokeWidth,
    EditorTool? tool,
    double? opacity,
  }) {
    return Stroke(
      id: id ?? this.id,
      points: points ?? this.points,
      color: color ?? this.color,
      strokeWidth: strokeWidth ?? this.strokeWidth,
      tool: tool ?? this.tool,
      opacity: opacity ?? this.opacity,
    );
  }

  /// Perpendicular distance from [p] to line segment [a]→[b].
  static double _distanceToSegment(Offset p, Offset a, Offset b) {
    final ab = b - a;
    final lengthSq = ab.distanceSquared;
    if (lengthSq == 0) return (p - a).distance;

    final t = ((p - a).dx * ab.dx + (p - a).dy * ab.dy) / lengthSq;
    final clamped = t.clamp(0.0, 1.0);
    final projection = a + ab * clamped;
    return (p - projection).distance;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Stroke && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
