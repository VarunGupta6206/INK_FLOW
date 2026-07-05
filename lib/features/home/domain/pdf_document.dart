import 'package:flutter/foundation.dart';

/// A PDF document the user has recently opened.
@immutable
class PdfDocument {
  const PdfDocument({
    required this.id,
    required this.title,
    required this.lastOpened,
    required this.icon,
    required this.color,
  });

  final String id;
  final String title;
  final DateTime lastOpened;
  final String icon;
  final int color;
}
