import 'package:flutter/material.dart';

import '../domain/editor_page.dart';

/// Configurable page background painter.
///
/// Renders dotted, ruled, grid, or blank backgrounds. Extracted from
/// the original `_PaperTexturePainter` to support multiple background types.
class PaperBackground extends StatelessWidget {
  const PaperBackground({
    super.key,
    required this.background,
  });

  final PageBackground background;

  @override
  Widget build(BuildContext context) {
    if (background == PageBackground.blank) {
      return const SizedBox.expand();
    }

    final colorScheme = Theme.of(context).colorScheme;
    final patternColor = colorScheme.surfaceContainerHighest;

    return RepaintBoundary(
      child: CustomPaint(
        painter: _BackgroundPainter(
          background: background,
          patternColor: patternColor,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _BackgroundPainter extends CustomPainter {
  _BackgroundPainter({
    required this.background,
    required this.patternColor,
  });

  final PageBackground background;
  final Color patternColor;

  @override
  void paint(Canvas canvas, Size size) {
    switch (background) {
      case PageBackground.blank:
        break;
      case PageBackground.dotted:
        _paintDotted(canvas, size);
      case PageBackground.ruled:
        _paintRuled(canvas, size);
      case PageBackground.grid:
        _paintGrid(canvas, size);
    }
  }

  void _paintDotted(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = patternColor.withValues(alpha: 0.25)
      ..style = PaintingStyle.fill;

    const spacing = 24.0;
    for (double x = spacing; x < size.width; x += spacing) {
      for (double y = spacing; y < size.height; y += spacing) {
        canvas.drawCircle(Offset(x, y), 0.6, paint);
      }
    }
  }

  void _paintRuled(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = patternColor.withValues(alpha: 0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    const spacing = 32.0;
    const topMargin = 80.0;

    for (double y = topMargin; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }

    // Left margin line.
    final marginPaint = Paint()
      ..color = patternColor.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    canvas.drawLine(
      const Offset(64, 0),
      Offset(64, size.height),
      marginPaint,
    );
  }

  void _paintGrid(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = patternColor.withValues(alpha: 0.18)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5;

    const spacing = 24.0;

    // Vertical lines.
    for (double x = spacing; x < size.width; x += spacing) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }

    // Horizontal lines.
    for (double y = spacing; y < size.height; y += spacing) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _BackgroundPainter old) =>
      background != old.background || patternColor != old.patternColor;
}
