import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'reviews_dao.g.dart';

@DriftAccessor(tables: [Reviews])
class ReviewsDao extends DatabaseAccessor<AppDatabase> with _$ReviewsDaoMixin {
  ReviewsDao(super.attachedDatabase);

  Stream<ReviewRow?> watchForMovie(int movieId) =>
      (select(reviews)..where((r) => r.movieId.equals(movieId)))
          .watchSingleOrNull();

  Future<ReviewRow?> findForMovie(int movieId) =>
      (select(reviews)..where((r) => r.movieId.equals(movieId)))
          .getSingleOrNull();

  Future<void> insertReview(ReviewsCompanion row) async {
    await into(reviews).insert(row);
  }

  Future<void> updateForMovie(int movieId, ReviewsCompanion changes) async {
    await (update(reviews)..where((r) => r.movieId.equals(movieId)))
        .write(changes);
  }

  Future<void> deleteForMovie(int movieId) async {
    await (delete(reviews)..where((r) => r.movieId.equals(movieId))).go();
  }
}
