import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/movie.dart';
import '../../di/providers.dart';

/// Watches the watchlist table: adding a movie on the details screen
/// updates My List immediately, with no manual refresh.
class MyListNotifier extends StreamNotifier<List<Movie>> {
  @override
  Stream<List<Movie>> build() =>
      ref.watch(watchlistRepositoryProvider).watchAll();

  Future<void> remove(int movieId) =>
      ref.read(watchlistRepositoryProvider).remove(movieId);
}

final myListProvider = StreamNotifierProvider<MyListNotifier, List<Movie>>(
  MyListNotifier.new,
);

/// Whether one movie is saved, plus the add/remove action.
class IsSavedNotifier extends StreamNotifier<bool> {
  IsSavedNotifier(this.movieId);

  final int movieId;

  @override
  Stream<bool> build() =>
      ref.watch(watchlistRepositoryProvider).watchIsSaved(movieId);

  Future<void> toggle(Movie movie) async {
    final repository = ref.read(watchlistRepositoryProvider);
    if (state.value ?? false) {
      await repository.remove(movieId);
    } else {
      await repository.add(movie);
    }
  }
}

final isSavedProvider = StreamNotifierProvider.autoDispose
    .family<IsSavedNotifier, bool, int>(IsSavedNotifier.new);
