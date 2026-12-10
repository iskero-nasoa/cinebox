import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/models/review.dart';
import '../../di/providers.dart';

/// The user's review of one movie (null when there is none yet),
/// plus the save and delete actions used by the form.
class MovieReviewNotifier extends StreamNotifier<Review?> {
  MovieReviewNotifier(this.movieId);

  final int movieId;

  @override
  Stream<Review?> build() =>
      ref.watch(reviewRepositoryProvider).watchReview(movieId);

  Future<void> save({
    required String movieTitle,
    required int score,
    required String comment,
  }) =>
      ref.read(reviewRepositoryProvider).saveReview(
            movieId: movieId,
            movieTitle: movieTitle,
            score: score,
            comment: comment,
          );

  Future<void> delete() =>
      ref.read(reviewRepositoryProvider).deleteReview(movieId);
}

final movieReviewProvider = StreamNotifierProvider.autoDispose
    .family<MovieReviewNotifier, Review?, int>(MovieReviewNotifier.new);
