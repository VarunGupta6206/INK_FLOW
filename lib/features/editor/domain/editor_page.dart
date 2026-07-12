import 'package:flutter/foundation.dart';

import 'stroke.dart';

/// Background pattern rendered behind strokes on a page.
enum PageBackground {
  /// No pattern — clean white/dark surface.
  blank,

  /// Dot grid pattern (default for new pages).
  dotted,

  /// Horizontal ruled lines.
  ruled,

  /// Square grid pattern.
  grid,
}

/// A single page within an editor document.
///
/// Each page owns its strokes and background configuration. Pages are
/// ordered by [sortOrder] inside an [EditorDocument].
@immutable
class EditorPage {
  const EditorPage({
    required this.id,
    this.strokes = const [],
    this.background = PageBackground.dotted,
    required this.sortOrder,
    required this.createdAt,
  });

  /// Unique page identifier.
  final String id;

  /// All strokes drawn on this page.
  final List<Stroke> strokes;

  /// Background pattern for this page.
  final PageBackground background;

  /// Position of this page within the document.
  final int sortOrder;

  /// When this page was created.
  final DateTime createdAt;

  EditorPage copyWith({
    String? id,
    List<Stroke>? strokes,
    PageBackground? background,
    int? sortOrder,
    DateTime? createdAt,
  }) {
    return EditorPage(
      id: id ?? this.id,
      strokes: strokes ?? this.strokes,
      background: background ?? this.background,
      sortOrder: sortOrder ?? this.sortOrder,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is EditorPage &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
