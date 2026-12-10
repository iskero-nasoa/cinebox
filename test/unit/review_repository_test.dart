import 'package:cinebox/data/db/app_database.dart';
import 'package:cinebox/data/models/review.dart';
import 'package:cinebox/data/repositories/review_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late ReviewRepository repository;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repository = ReviewRepository(db);
  });

  tearDown(() => db.close());

  test('saving twice creates one review and then updates it', () async {
    await repository.saveReview(
      movieId: 1,
      movieTitle: 'Dune',
      score: 7,
      comment: 'Good',
    );
    await repository.saveReview(
      movieId: 1,
      movieTitle: 'Dune',
      score: 9,
      comment: '  Even better the second time  ',
    );

    final review = await repository.watchReview(1).first;
    expect(review!.score, 9);
    expect(review.comment, 'Even better the second time');
    expect(await db.select(db.reviews).get(), hasLength(1));
  });

  test('deleting a review leaves nothing for that movie', () async {
    await repository.saveReview(
      movieId: 1,
      movieTitle: 'Dune',
      score: 7,
      comment: 'Good',
    );
    await repository.deleteReview(1);

    expect(await repository.watchReview(1).first, isNull);
  });

  test('invalid input is rejected before it reaches the database', () async {
    await expectLater(
      repository.saveReview(
        movieId: 1,
        movieTitle: 'Dune',
        score: 7,
        comment: '   ',
      ),
      throwsArgumentError,
    );
    await expectLater(
      repository.saveReview(
        movieId: 1,
        movieTitle: 'Dune',
        score: 11,
        comment: 'Too high',
      ),
      throwsArgumentError,
    );
  });

  test('comment validation rules', () {
    expect(Review.validateComment(''), isNotNull);
    expect(Review.validateComment('a' * 501), isNotNull);
    expect(Review.validateComment('Great movie'), isNull);
  });
}
