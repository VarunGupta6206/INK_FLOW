import 'package:flutter/material.dart';

import '../../home/domain/note_template.dart';
import '../../home/domain/pdf_document.dart';
import '../../home/domain/tag.dart';
import '../domain/note.dart';
import '../domain/notebook.dart';

/// Centralized mock data for InkFlow v1.
///
/// All data is deterministic so screenshots and tests stay reproducible.
abstract final class MockDataSource {
  // ──────────────────────────────────────────────
  // Folders
  // ──────────────────────────────────────────────

  static const List<NotebookFolder> folders = [
    NotebookFolder(
      id: 'personal',
      name: 'Personal',
      icon: Icons.person_outline,
      color: Color(0xFF162839),
    ),
    NotebookFolder(
      id: 'work',
      name: 'Work',
      icon: Icons.work_outline,
      color: Color(0xFF735C00),
    ),
    NotebookFolder(
      id: 'creative',
      name: 'Creative',
      icon: Icons.palette_outlined,
      color: Color(0xFF252728),
    ),
    NotebookFolder(
      id: 'archive',
      name: 'Archive',
      icon: Icons.inventory_2_outlined,
      color: Color(0xFF3A3D3E),
    ),
  ];

  // ──────────────────────────────────────────────
  // Notebooks
  // ──────────────────────────────────────────────

  static final List<Notebook> notebooks = [
    Notebook(
      id: 'nb-1',
      title: 'Project Alpha',
      folderId: 'work',
      spineColor: const Color(0xFF162839),
      coverIcon: Icons.architecture,
      pageCount: 42,
      lastModified: DateTime(2026, 7, 5, 9, 30),
      isFavorite: true,
      preview: 'Initial design system breakdown and quarterly goals.',
    ),
    Notebook(
      id: 'nb-2',
      title: 'Daily Reflections',
      folderId: 'personal',
      spineColor: const Color(0xFF735C00),
      coverIcon: Icons.menu_book,
      pageCount: 128,
      lastModified: DateTime(2026, 7, 4, 18, 12),
      isFavorite: true,
      preview: 'A quiet walk. Coffee with Mira. Re-read chapter three.',
    ),
    Notebook(
      id: 'nb-3',
      title: 'Design Ideas',
      folderId: 'creative',
      spineColor: const Color(0xFF252728),
      coverIcon: Icons.brush_outlined,
      pageCount: 15,
      lastModified: DateTime(2026, 7, 2, 14, 5),
      isFavorite: true,
      preview: 'Exploring analog textures in digital surfaces.',
    ),
    Notebook(
      id: 'nb-4',
      title: 'Q3 Strategy',
      folderId: 'work',
      spineColor: const Color(0xFF3A3D3E),
      coverIcon: Icons.insights,
      pageCount: 24,
      lastModified: DateTime(2026, 6, 28, 11, 45),
      isFavorite: false,
      preview: 'Market positioning and competitive landscape notes.',
    ),
    Notebook(
      id: 'nb-5',
      title: 'Recipe Box',
      folderId: 'personal',
      spineColor: const Color(0xFFBA1A1A),
      coverIcon: Icons.restaurant_menu,
      pageCount: 67,
      lastModified: DateTime(2026, 6, 25, 19, 20),
      isFavorite: false,
      preview: 'Sourdough, ramen broth, and the perfect espresso.',
    ),
    Notebook(
      id: 'nb-6',
      title: 'Travel Plans',
      folderId: 'personal',
      spineColor: const Color(0xFF162839),
      coverIcon: Icons.flight_takeoff,
      pageCount: 9,
      lastModified: DateTime(2026, 6, 20, 8, 0),
      isFavorite: true,
      preview: 'Kyoto in autumn — temples, gardens, and quiet cafés.',
    ),
    Notebook(
      id: 'nb-7',
      title: 'Reading List',
      folderId: 'archive',
      spineColor: const Color(0xFF735C00),
      coverIcon: Icons.auto_stories,
      pageCount: 12,
      lastModified: DateTime(2026, 6, 15, 21, 30),
      isFavorite: false,
      preview: 'Books to revisit and a few worth buying.',
    ),
    Notebook(
      id: 'nb-8',
      title: 'Brand Voice',
      folderId: 'work',
      spineColor: const Color(0xFFE9C349),
      coverIcon: Icons.campaign_outlined,
      pageCount: 31,
      lastModified: DateTime(2026, 6, 10, 15, 0),
      isFavorite: true,
      preview: 'Tone, vocabulary, and the words we will not use.',
    ),
  ];

  // ──────────────────────────────────────────────
  // Notes
  // ──────────────────────────────────────────────

  static final List<Note> notes = [
    Note(
      id: 'note-1',
      notebookId: 'nb-1',
      title: 'Standup notes — July 5',
      preview: 'Reviewed roadmap. Mira owns the editor shell. Theo picks fonts.',
      lastModified: DateTime(2026, 7, 5, 9, 30),
      isFavorite: false,
      tags: const ['meeting', 'work'],
    ),
    Note(
      id: 'note-2',
      notebookId: 'nb-2',
      title: 'Morning pages',
      preview: 'A quiet walk. Coffee with Mira. Re-read chapter three.',
      lastModified: DateTime(2026, 7, 4, 7, 0),
      isFavorite: true,
      tags: const ['reflection'],
    ),
    Note(
      id: 'note-3',
      notebookId: 'nb-3',
      title: 'Texture studies',
      preview: 'Paper fibers, ink bleed, and how light falls on linen.',
      lastModified: DateTime(2026, 7, 2, 14, 5),
      isFavorite: true,
      tags: const ['design'],
    ),
    Note(
      id: 'note-4',
      notebookId: 'nb-4',
      title: 'Competitor scan',
      preview: 'Notes on three direct competitors and one adjacent product.',
      lastModified: DateTime(2026, 6, 28, 11, 45),
      isFavorite: false,
      tags: const ['research'],
    ),
    Note(
      id: 'note-5',
      notebookId: 'nb-5',
      title: 'Sourdough, attempt 12',
      preview: 'Finally a proper crust. 24h cold ferment did the trick.',
      lastModified: DateTime(2026, 6, 25, 19, 20),
      isFavorite: true,
      tags: const ['cooking'],
    ),
    Note(
      id: 'note-6',
      notebookId: 'nb-8',
      title: 'Vocabulary we keep',
      preview: 'Crafted, considered, calm. Drop "synergy" forever.',
      lastModified: DateTime(2026, 6, 10, 15, 0),
      isFavorite: true,
      tags: const ['brand'],
    ),
  ];

  // ──────────────────────────────────────────────
  // Templates
  // ──────────────────────────────────────────────

  static const List<NoteTemplate> templates = [
    NoteTemplate(
      id: 'tpl-1',
      title: 'Blank Page',
      subtitle: 'Start from a clean sheet.',
      icon: 'edit_note',
      color: 0xFF162839,
    ),
    NoteTemplate(
      id: 'tpl-2',
      title: 'Daily Journal',
      subtitle: 'Morning intention and evening reflection.',
      icon: 'wb_sunny',
      color: 0xFF735C00,
    ),
    NoteTemplate(
      id: 'tpl-3',
      title: 'Meeting Notes',
      subtitle: 'Agenda, decisions, and action items.',
      icon: 'event_note',
      color: 0xFF252728,
    ),
    NoteTemplate(
      id: 'tpl-4',
      title: 'Project Brief',
      subtitle: 'Goals, scope, and constraints.',
      icon: 'flag',
      color: 0xFFBA1A1A,
    ),
    NoteTemplate(
      id: 'tpl-5',
      title: 'Sketchbook',
      subtitle: 'Loose ideas and quick diagrams.',
      icon: 'gesture',
      color: 0xFF3A3D3E,
    ),
    NoteTemplate(
      id: 'tpl-6',
      title: 'Reading Log',
      subtitle: 'Quotes, summaries, and takeaways.',
      icon: 'auto_stories',
      color: 0xFFE9C349,
    ),
  ];

  // ──────────────────────────────────────────────
  // PDFs
  // ──────────────────────────────────────────────

  static final List<PdfDocument> pdfs = [
    PdfDocument(
      id: 'pdf-1',
      title: 'Q3 Planning Deck',
      lastOpened: DateTime(2026, 7, 3, 16, 20),
      icon: 'picture_as_pdf',
      color: 0xFF162839,
    ),
    PdfDocument(
      id: 'pdf-2',
      title: 'Brand Guidelines 2026',
      lastOpened: DateTime(2026, 6, 29, 10, 5),
      icon: 'picture_as_pdf',
      color: 0xFF735C00,
    ),
    PdfDocument(
      id: 'pdf-3',
      title: 'Research Report',
      lastOpened: DateTime(2026, 6, 22, 14, 40),
      icon: 'picture_as_pdf',
      color: 0xFF252728,
    ),
  ];

  // ──────────────────────────────────────────────
  // Tags
  // ──────────────────────────────────────────────

  static const List<Tag> tags = [
    Tag(id: 'meeting', label: 'Meeting', color: 0xFF162839),
    Tag(id: 'reflection', label: 'Reflection', color: 0xFF735C00),
    Tag(id: 'design', label: 'Design', color: 0xFFBA1A1A),
    Tag(id: 'research', label: 'Research', color: 0xFF3A3D3E),
    Tag(id: 'cooking', label: 'Cooking', color: 0xFFE9C349),
    Tag(id: 'brand', label: 'Brand', color: 0xFF252728),
    Tag(id: 'work', label: 'Work', color: 0xFF2C3E50),
  ];
}
