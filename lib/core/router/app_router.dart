import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/notebooks/presentation/screens/notebook_dashboard_screen.dart';
import '../../features/notebooks/presentation/screens/notebook_view_screen.dart';
import '../../features/editor/presentation/screens/editor_screen.dart';
import '../../features/search/presentation/screens/search_screen.dart';
import '../../features/favorites/presentation/screens/favorites_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/templates/presentation/screens/template_gallery_screen.dart';
import '../../features/tags/presentation/screens/tag_manager_screen.dart';
import '../../features/archive/presentation/screens/archive_screen.dart';
import '../../features/archive/presentation/screens/trash_screen.dart';
import '../../features/theme/presentation/screens/theme_manager_screen.dart';
import '../../features/recent/presentation/screens/recent_files_screen.dart';
import '../../features/onboarding/presentation/screens/onboarding_screen.dart';
import '../../features/pdf_reader/presentation/screens/pdf_reader_screen.dart';
import '../../shared/widgets/adaptive_scaffold.dart';

/// Route names for type-safe navigation.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String home = '/';
  static const String notebooks = '/notebooks';
  static const String notebookView = '/notebooks/:id';
  static const String editor = '/editor/:id';
  static const String search = '/search';
  static const String favorites = '/favorites';
  static const String settings = '/settings';
  static const String profile = '/profile';
  static const String templates = '/templates';
  static const String tags = '/tags';
  static const String archive = '/archive';
  static const String trash = '/trash';
  static const String themeManager = '/theme-manager';
  static const String recentFiles = '/recent';
  static const String pdfReader = '/pdf-reader/:id';
}

/// Global navigator key for GoRouter.
final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>();

/// GoRouter configuration for InkFlow.
final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: AppRoutes.splash,
  routes: [
    // ─── Splash (no shell) ───
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashScreen(),
    ),

    // ─── Onboarding (no shell) ───
    GoRoute(
      path: AppRoutes.onboarding,
      builder: (context, state) => const OnboardingScreen(),
    ),

    // ─── Search (no shell — focused fullscreen) ───
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: AppRoutes.search,
      builder: (context, state) => const SearchScreen(),
    ),

    // ─── Editor (no shell — fullscreen canvas with slide-up) ───
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: AppRoutes.editor,
      pageBuilder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        final noteId = state.uri.queryParameters['noteId'];
        return CustomTransitionPage(
          key: state.pageKey,
          child: EditorScreen(notebookId: id, noteId: noteId),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curvedAnimation = CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            );
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 0.05),
                end: Offset.zero,
              ).animate(curvedAnimation),
              child: FadeTransition(
                opacity: curvedAnimation,
                child: child,
              ),
            );
          },
        );
      },
    ),

    // ─── PDF Reader (no shell) ───
    GoRoute(
      parentNavigatorKey: _rootNavigatorKey,
      path: AppRoutes.pdfReader,
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return PdfReaderScreen(documentId: id);
      },
    ),

    // ─── Shell route (sidebar + bottom nav) ───
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) {
        return AdaptiveScaffold(
          currentPath: state.uri.toString(),
          child: child,
        );
      },
      routes: [
        GoRoute(
          path: AppRoutes.home,
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const HomeScreen(),
            transitionsBuilder: _fadeTransition,
          ),
        ),
        GoRoute(
          path: AppRoutes.notebooks,
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const NotebookDashboardScreen(),
            transitionsBuilder: _fadeTransition,
          ),
          routes: [
            GoRoute(
              path: ':id',
              parentNavigatorKey: _rootNavigatorKey,
              builder: (context, state) {
                final id = state.pathParameters['id'] ?? '';
                return NotebookViewScreen(notebookId: id);
              },
            ),
          ],
        ),
        GoRoute(
          path: AppRoutes.favorites,
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const FavoritesScreen(),
            transitionsBuilder: _fadeTransition,
          ),
        ),
        GoRoute(
          path: AppRoutes.tags,
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const TagManagerScreen(),
            transitionsBuilder: _fadeTransition,
          ),
        ),
        GoRoute(
          path: AppRoutes.templates,
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const TemplateGalleryScreen(),
            transitionsBuilder: _fadeTransition,
          ),
        ),
        GoRoute(
          path: AppRoutes.archive,
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const ArchiveScreen(),
            transitionsBuilder: _fadeTransition,
          ),
        ),
        GoRoute(
          path: AppRoutes.trash,
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const TrashScreen(),
            transitionsBuilder: _fadeTransition,
          ),
        ),
        GoRoute(
          path: AppRoutes.settings,
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const SettingsScreen(),
            transitionsBuilder: _fadeTransition,
          ),
        ),
        GoRoute(
          path: AppRoutes.profile,
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const ProfileScreen(),
            transitionsBuilder: _fadeTransition,
          ),
        ),
        GoRoute(
          path: AppRoutes.themeManager,
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const ThemeManagerScreen(),
            transitionsBuilder: _fadeTransition,
          ),
        ),
        GoRoute(
          path: AppRoutes.recentFiles,
          pageBuilder: (context, state) => CustomTransitionPage(
            key: state.pageKey,
            child: const RecentFilesScreen(),
            transitionsBuilder: _fadeTransition,
          ),
        ),
      ],
    ),
  ],
);

/// Smooth fade transition for shell routes.
Widget _fadeTransition(
  BuildContext context,
  Animation<double> animation,
  Animation<double> secondaryAnimation,
  Widget child,
) {
  return FadeTransition(
    opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
    child: child,
  );
}
