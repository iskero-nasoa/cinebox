import 'package:drift/drift.dart';

import '../db/app_database.dart';
import '../db/db_mappers.dart';
import '../models/review.dart';

/// Creates, edits and deletes the user's reviews in the local database.
class ReviewRepository {
  ReviewRepository(this._db);

  final AppDatabase _db;

  Stream<Review?> watchReview(int movieId) => _db.reviewsDao
      .watchForMovie(movieId)
      .map((row) => row?.toDomain());

  /// Creates the review, or updates it if this movie already has one.
  Future<void> saveReview({
    required int movieId,
    required String movieTitle,
    required int score,
    required String comment,
  }) async {
    final error = Review.validateComment(comment);
    if (error != null) throw ArgumentError(error);
    if (!Review.isValidScore(score)) {
      throw ArgumentError('Score must be between 1 and 10.');
    }

    final now = DateTime.now();
    final existing = await _db.reviewsDao.findForMovie(movieId);
    if (existing == null) {
      await _db.reviewsDao.insertReview(
        ReviewsCompanion.insert(
          movieId: movieId,
          movieTitle: movieTitle,
          score: score,
          comment: comment.trim(),
          createdAt: now,
          updatedAt: now,
        ),
      );
    } else {
      await _db.reviewsDao.updateForMovie(
        movieId,
        ReviewsCompanion(
          score: Value(score),
          comment: Value(comment.trim()),
          updatedAt: Value(now),
        ),
      );
    }
  }

  Future<void> deleteReview(int movieId) =>
      _db.reviewsDao.deleteForMovie(movieId);
}
