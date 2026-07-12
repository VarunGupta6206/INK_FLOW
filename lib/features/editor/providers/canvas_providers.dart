import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/stroke.dart';

/// Canvas transformation matrix (pan + zoom).
final canvasTransformProvider = StateProvider.autoDispose<Matrix4>(
  (ref) => Matrix4.identity(),
);

/// Derived: current zoom scale from the transform matrix.
final canvasScaleProvider = Provider.autoDispose<double>((ref) {
  final matrix = ref.watch(canvasTransformProvider);
  return matrix.getMaxScaleOnAxis();
});

/// Whether the editor is in focus mode (UI faded, drawing emphasized).
final isFocusModeProvider = StateProvider.autoDispose<bool>(
  (ref) => false,
);

/// The stroke currently being drawn (null when not drawing).
final activeStrokeProvider = StateProvider.autoDispose<Stroke?>(
  (ref) => null,
);

/// Whether the color picker panel is currently visible.
final isColorPickerVisibleProvider = StateProvider.autoDispose<bool>(
  (ref) => false,
);

/// Whether the thickness slider popup is currently visible.
final isThicknessSliderVisibleProvider = StateProvider.autoDispose<bool>(
  (ref) => false,
);
