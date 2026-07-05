import 'package:flutter/material.dart';

/// A notebook belonging to a folder. Mocks the structure of a future
/// persisted record so the UI can be developed independently of storage.
@immutable
class Notebook {
  const Notebook({
    required this.id,
    required this.title,
    required this.folderId,
    required this.spineColor,
    required this.coverIcon,
    required this.pageCount,
    required this.lastModified,
    required this.isFavorite,
    this.preview,
  });

  final String id;
  final String title;
  final String folderId;
  final Color spineColor;
  final IconData coverIcon;
  final int pageCount;
  final DateTime lastModified;
  final bool isFavorite;
  final String? preview;
}

/// A folder that groups notebooks.
@immutable
class NotebookFolder {
  const NotebookFolder({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
  });

  final String id;
  final String name;
  final IconData icon;
  final Color color;
}

/// Sort options for notebook listings.
enum NotebookSort { recentlyModified, nameAscending, pageCount, favorites }

/// Layout mode for the dashboard.
enum NotebookViewMode { grid, list }
