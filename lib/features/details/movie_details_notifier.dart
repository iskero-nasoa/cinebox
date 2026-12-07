import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/movie.dart';
import '../../di/providers.dart';

/// Loads one movie. The movie id is the family argument,
/// passed to the constructor (Riverpod 3 style).
class MovieDetailsNotifier extends AsyncNotifier<MovieDetails> {
  MovieDetailsNotifier(this.movieId);

  final int movieId;

  @override
  Future<MovieDetails> build() =>
      ref.watch(movieRepositoryProvider).getMovieDetails(movieId);

  Future<void> retry() async {
    ref.invalidateSelf();
    try {
      await future;
    } catch (_) {
      // Shown by the UI.
    }
  }
}

final movieDetailsProvider = AsyncNotifierProvider.autoDispose
    .family<MovieDetailsNotifier, MovieDetails, int>(MovieDetailsNotifier.new);
