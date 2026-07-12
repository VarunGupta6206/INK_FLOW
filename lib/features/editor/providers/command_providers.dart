import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/editor_command.dart';
import 'editor_providers.dart';

/// Undo/redo command stack for the editor.
final commandStackProvider =
    StateNotifierProvider.autoDispose<CommandStackNotifier, CommandStackState>(
  (ref) => CommandStackNotifier(ref),
);

/// Whether the undo operation is available.
final canUndoProvider = Provider.autoDispose<bool>((ref) {
  return ref.watch(commandStackProvider).undoStack.isNotEmpty;
});

/// Whether the redo operation is available.
final canRedoProvider = Provider.autoDispose<bool>((ref) {
  return ref.watch(commandStackProvider).redoStack.isNotEmpty;
});

/// State of the command stack.
class CommandStackState {
  const CommandStackState({
    this.undoStack = const [],
    this.redoStack = const [],
  });

  final List<EditorCommand> undoStack;
  final List<EditorCommand> redoStack;

  CommandStackState copyWith({
    List<EditorCommand>? undoStack,
    List<EditorCommand>? redoStack,
  }) {
    return CommandStackState(
      undoStack: undoStack ?? this.undoStack,
      redoStack: redoStack ?? this.redoStack,
    );
  }
}

/// Manages command execution with undo and redo support.
///
/// Each command mutates the document through [EditorDocumentNotifier] and
/// is pushed onto the undo stack. Redo stack is cleared on new commands.
class CommandStackNotifier extends StateNotifier<CommandStackState> {
  CommandStackNotifier(this._ref) : super(const CommandStackState());

  final Ref _ref;

  /// Maximum number of commands to keep in the undo stack.
  static const _maxStackSize = 100;

  /// Executes a command, pushes it onto the undo stack, and clears redo.
  void execute(EditorCommand command) {
    final docNotifier = _ref.read(editorDocumentProvider.notifier);
    final currentDoc = _ref.read(editorDocumentProvider).valueOrNull;
    if (currentDoc == null) return;

    final newDoc = command.execute(currentDoc);
    docNotifier.updateDocument(newDoc);

    final newUndo = [...state.undoStack, command];
    if (newUndo.length > _maxStackSize) {
      newUndo.removeAt(0);
    }

    state = CommandStackState(
      undoStack: newUndo,
      redoStack: const [],
    );
  }

  /// Undoes the last command.
  void undo() {
    if (state.undoStack.isEmpty) return;

    final docNotifier = _ref.read(editorDocumentProvider.notifier);
    final currentDoc = _ref.read(editorDocumentProvider).valueOrNull;
    if (currentDoc == null) return;

    final command = state.undoStack.last;
    final newDoc = command.undo(currentDoc);
    docNotifier.updateDocument(newDoc);

    state = state.copyWith(
      undoStack: state.undoStack.sublist(0, state.undoStack.length - 1),
      redoStack: [...state.redoStack, command],
    );
  }

  /// Redoes the last undone command.
  void redo() {
    if (state.redoStack.isEmpty) return;

    final docNotifier = _ref.read(editorDocumentProvider.notifier);
    final currentDoc = _ref.read(editorDocumentProvider).valueOrNull;
    if (currentDoc == null) return;

    final command = state.redoStack.last;
    final newDoc = command.execute(currentDoc);
    docNotifier.updateDocument(newDoc);

    state = state.copyWith(
      undoStack: [...state.undoStack, command],
      redoStack: state.redoStack.sublist(0, state.redoStack.length - 1),
    );
  }

  /// Clears both stacks (e.g. when switching documents).
  void clear() {
    state = const CommandStackState();
  }
}
