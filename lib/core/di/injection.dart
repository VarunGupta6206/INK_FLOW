import 'package:get_it/get_it.dart';

import '../../features/editor/data/editor_repository.dart';
import '../../features/home/data/home_repositories.dart';
import '../../features/notebooks/data/note_repository.dart';
import '../../features/notebooks/data/notebook_repository.dart';

/// Global GetIt service locator instance.
final getIt = GetIt.instance;

/// Initialize all dependency injection bindings.
Future<void> configureDependencies() async {
  // ─── Notebooks ───
  getIt.registerLazySingleton<NotebookRepository>(
    () => const MockNotebookRepository(),
  );
  getIt.registerLazySingleton<NoteRepository>(() => const MockNoteRepository());

  // ─── Home ───
  getIt.registerLazySingleton<TemplateRepository>(
    () => const MockTemplateRepository(),
  );
  getIt.registerLazySingleton<PdfRepository>(() => const MockPdfRepository());
  getIt.registerLazySingleton<TagRepository>(() => const MockTagRepository());

  // ─── Editor ───
  getIt.registerLazySingleton<EditorRepository>(
    () => MockEditorRepository(),
  );
}
