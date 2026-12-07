import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/movie.dart';
import '../../di/providers.dart';

class HomeState {
  const HomeState({
    required this.trending,
    required this.popular,
    required this.topRated,
  });

  final List<Movie> trending;
  final List<Movie> popular;
  final List<Movie> topRated;

  bool get isEmpty => trending.isEmpty && popular.isEmpty && topRated.isEmpty;
}

/// Loads the three Home rows in parallel.
/// AsyncNotifier exposes AsyncValue: loading, error or data.
class HomeNotifier extends AsyncNotifier<HomeState> {
  @override
  Future<HomeState> build() async {
    final repository = ref.watch(movieRepositoryProvider);
    final results = await Future.wait([
      repository.getTrending(),
      repository.getPopular(),
      repository.getTopRated(),
    ]);
    return HomeState(
      trending: results[0],
      popular: results[1],
      topRated: results[2],
    );
  }

  /// Used by Retry and pull-to-refresh.
  Future<void> refresh() async {
    ref.invalidateSelf();
    try {
      await future;
    } catch (_) {
      // The error is already in `state`; the UI shows it with a Retry button.
    }
  }
}

final homeProvider = AsyncNotifierProvider<HomeNotifier, HomeState>(
  HomeNotifier.new,
);
