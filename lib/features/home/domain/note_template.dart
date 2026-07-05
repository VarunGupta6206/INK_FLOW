import 'package:flutter/foundation.dart';

/// A starter template surfaced in the home dashboard.
@immutable
class NoteTemplate {
  const NoteTemplate({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  final String id;
  final String title;
  final String subtitle;
  final String icon;
  final int color;
}
