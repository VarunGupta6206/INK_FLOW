import 'dart:ui';

import 'package:flutter/foundation.dart';

/// A single point within a stroke.
///
/// Captures position, pressure (for future Apple Pencil support), and
/// timestamp for velocity-based smoothing.
@immutable
class StrokePoint {
  const StrokePoint({
    required this.x,
    required this.y,
    this.pressure = 1.0,
    this.timestamp,
  });

  /// Horizontal canvas position.
  final double x;

  /// Vertical canvas position.
  final double y;

  /// Pressure from 0.0 (no pressure) to 1.0 (full pressure).
  /// Defaults to 1.0 for touch/mouse input; Apple Pencil will supply real
  /// values via Platform Channels.
  final double pressure;

  /// Epoch milliseconds when this point was recorded.
  final int? timestamp;

  /// Convenience getter as an [Offset].
  Offset get offset => Offset(x, y);

  StrokePoint copyWith({
    double? x,
    double? y,
    double? pressure,
    int? timestamp,
  }) {
    return StrokePoint(
      x: x ?? this.x,
      y: y ?? this.y,
      pressure: pressure ?? this.pressure,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is StrokePoint &&
          runtimeType == other.runtimeType &&
          x == other.x &&
          y == other.y &&
          pressure == other.pressure;

  @override
  int get hashCode => Object.hash(x, y, pressure);
}
