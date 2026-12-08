import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/movie.dart';
import '../../data/models/movie_category.dart';
import '../../data/repositories/movie_repository.dart';
import '../../di/providers.dart';

class HomeState {
  const HomeState({
    required this.trending,
    required this.popular,
    required this.topRated,
  });

  factory HomeState.fromMap(Map<MovieCategory, List<Movie>> map) => HomeState(
        trending: map[MovieCategory.trending] ?? const [],
        popular: map[MovieCategory.popular] ?? const [],
        topRated: map[MovieCategory.topRated] ?? const [],
      );

  final List<Movie> trending;
  final List<Movie> popular;
  final List<Movie> topRated;

  bool get isEmpty => trending.isEmpty && popular.isEmpty && topRated.isEmpty;
}

/// Offline-first Home state.
/// It listens to the database stream; the network only refreshes the database.
class HomeNotifier extends StreamNotifier<HomeState> {
  @override
  Stream<HomeState> build() async* {
    final repository = ref.watch(movieRepositoryProvider);
    final cached = HomeState.fromMap(await repository.watchHome().first);

    if (cached.isEmpty) {
      // Nothing saved yet: we must reach the API, and a failure is an error.
      await repository.refreshHome();
    } else {
      // Show saved movies at once and refresh them in the background.
      unawaited(_refreshQuietly(repository));
    }

    yield* repository.watchHome().map(HomeState.fromMap);
  }

  /// Pull-to-refresh. Returns false when offline; saved movies stay on screen.
  Future<bool> refresh() async {
    try {
      await ref.read(movieRepositoryProvider).refreshHome();
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Retry button on the error screen.
  void retry() => ref.invalidateSelf();

  Future<void> _refreshQuietly(MovieRepository repository) async {
    try {
      await repository.refreshHome();
    } catch (_) {
      // Offline: keep showing the cached movies.
    }
  }
}

final homeProvider = StreamNotifierProvider<HomeNotifier, HomeState>(
  HomeNotifier.new,
);
