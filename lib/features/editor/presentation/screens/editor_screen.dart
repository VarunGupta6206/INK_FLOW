import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../providers/canvas_providers.dart';
import '../../providers/editor_providers.dart';
import '../../widgets/color_picker_panel.dart';
import '../../widgets/editor_canvas.dart';
import '../../widgets/editor_toolbar.dart';
import '../../widgets/editor_top_bar.dart';
import '../../widgets/page_navigator.dart';
import '../../widgets/thickness_slider.dart';

/// Main editor screen — the core note-taking experience.
///
/// Assembles the canvas, floating toolbar, top bar, page navigator, and
/// overlay panels into a fullscreen editor layout. Manages document
/// lifecycle (load, auto-save, focus mode) through Riverpod providers.
class EditorScreen extends ConsumerStatefulWidget {
  const EditorScreen({
    super.key,
    required this.notebookId,
    this.noteId,
  });

  /// Notebook that owns this editor session.
  final String notebookId;

  /// Optional: open a specific note page within the notebook.
  final String? noteId;

  @override
  ConsumerState<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends ConsumerState<EditorScreen>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  late final AnimationController _focusController;
  late final Animation<double> _uiOpacity;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _focusController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _uiOpacity = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _focusController, curve: Curves.easeInOut),
    );

    // Load document after the first frame.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadDocument();
    });
  }

  void _loadDocument() {
    ref.read(editorDocumentProvider.notifier).loadDocument(
          notebookId: widget.notebookId,
          title: _titleForNotebook(widget.notebookId),
        );
  }

  /// Resolves a display title from the notebookId. In a real app this
  /// would come from the notebook repository; here we use the ID.
  String _titleForNotebook(String id) {
    const titles = {
      'nb-1': 'Project Alpha',
      'nb-2': 'Daily Reflections',
      'nb-3': 'Design Ideas',
      'nb-4': 'Q3 Strategy',
      'nb-5': 'Recipe Box',
      'nb-6': 'Travel Plans',
      'nb-7': 'Reading List',
      'nb-8': 'Brand Voice',
    };
    return titles[id] ?? 'Untitled';
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Save draft when app goes to background.
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      ref.read(editorDocumentProvider.notifier).save();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _focusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isFocusMode = ref.watch(isFocusModeProvider);
    final docAsync = ref.watch(editorDocumentProvider);
    final colorScheme = context.colorScheme;

    // Animate focus mode.
    if (isFocusMode) {
      _focusController.forward();
    } else {
      _focusController.reverse();
    }

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: docAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline,
                  size: 48, color: colorScheme.error),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Failed to load document',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
        ),
        data: (_) => _buildEditor(context),
      ),
    );
  }

  Widget _buildEditor(BuildContext context) {
    return Stack(
      children: [
        // ─── Canvas (full screen) ───
        const Positioned.fill(
          child: EditorCanvas(),
        ),

        // ─── Page Navigator (left side) ───
        const Positioned(
          top: 0,
          left: 0,
          bottom: 0,
          child: PageNavigator(),
        ),

        // ─── Top Bar ───
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: FadeTransition(
            opacity: _uiOpacity,
            child: const EditorTopBar(),
          ),
        ),

        // ─── Floating Toolbar ───
        Positioned(
          bottom: AppSpacing.xl,
          left: 0,
          right: 0,
          child: FadeTransition(
            opacity: _uiOpacity,
            child: const Center(
              child: EditorToolbar(),
            ),
          ),
        ),

        // ─── Color Picker (above toolbar) ───
        Positioned(
          bottom: AppSpacing.xl + 64,
          left: 0,
          right: 0,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 300),
              child: const ColorPickerPanel(),
            ),
          ),
        ),

        // ─── Thickness Slider (above toolbar) ───
        const Positioned(
          bottom: AppSpacing.xl + 64,
          left: 0,
          right: 0,
          child: Center(
            child: ThicknessSlider(),
          ),
        ),
      ],
    );
  }
}
