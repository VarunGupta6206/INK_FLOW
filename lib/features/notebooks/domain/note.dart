import 'package:flutter/foundation.dart';

/// A single note inside a notebook. Kept lightweight — version 1 reads from
/// mock data only.
@immutable
class Note {
  const Note({
    required this.id,
    required this.notebookId,
    required this.title,
    required this.preview,
    required this.lastModified,
    required this.isFavorite,
    this.tags = const [],
  });

  final String id;
  final String notebookId;
  final String title;
  final String preview;
  final DateTime lastModified;
  final bool isFavorite;
  final List<String> tags;
}
