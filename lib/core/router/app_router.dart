import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/details/movie_details_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/my_list/my_list_screen.dart';
import '../../features/review/review_form_screen.dart';
import '../../features/search/search_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/shell/main_shell.dart';

abstract final class AppRoutes {
  static const home = '/home';
  static const search = '/search';
  static const myList = '/my-list';
  static const settings = '/settings';

  static String movie(int id) => '/movie/$id';

  static String review(int movieId) => '/review/$movieId';
}

/// StatefulShellRoute gives every bottom-bar tab its own navigation stack,
/// so switching tabs keeps each tab's history.
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            MainShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.search,
                builder: (context, state) => const SearchScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.myList,
                builder: (context, state) => const MyListScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.settings,
                builder: (context, state) => const SettingsScreen(),
              ),
            ],
          ),
        ],
      ),
      // Outside the shell, so details open full screen over the bottom bar.
      GoRoute(
        path: '/movie/:id',
        builder: (context, state) => MovieDetailsScreen(
          movieId: int.tryParse(state.pathParameters['id'] ?? '') ?? 0,
          heroTag: state.extra as String?,
        ),
      ),
      GoRoute(
        path: '/review/:movieId',
        builder: (context, state) => ReviewFormScreen(
          movieId: int.tryParse(state.pathParameters['movieId'] ?? '') ?? 0,
          movieTitle: state.extra as String? ?? 'Movie',
        ),
      ),
    ],
  );
});
