import 'package:get_it/get_it.dart';

/// Global GetIt service locator instance.
final getIt = GetIt.instance;

/// Initialize all dependency injection bindings.
Future<void> configureDependencies() async {
  // Register services, repositories, and data sources here.
  // For Phase 1, we use mock data so no registrations needed yet.
  // Example:
  // getIt.registerLazySingleton<NotebookRepository>(() => NotebookRepositoryImpl());
}
