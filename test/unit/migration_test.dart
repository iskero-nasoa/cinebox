import 'package:cinebox/data/db/app_database.dart';
import 'package:cinebox/data/repositories/review_repository.dart';
import 'package:cinebox/data/repositories/watchlist_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

/// Builds a database exactly as schema version 1 created it
/// (movies + watchlist, no reviews) with one saved movie.
NativeDatabase _versionOneDatabase() {
  return NativeDatabase.memory(
    setup: (raw) {
      raw.execute('''
        CREATE TABLE movies (
          id INTEGER NOT NULL,
          category TEXT NOT NULL,
          position INTEGER NOT NULL,
          title TEXT NOT NULL,
          overview TEXT NOT NULL,
          rating REAL NOT NULL,
          poster_path TEXT NULL,
          backdrop_path TEXT NULL,
          release_date TEXT NULL,
          updated_at INTEGER NOT NULL,
          PRIMARY KEY (id, category)
        )
      ''');
      raw.execute('''
        CREATE TABLE watchlist (
          movie_id INTEGER NOT NULL PRIMARY KEY,
          title TEXT NOT NULL,
          overview TEXT NOT NULL,
          rating REAL NOT NULL,
          poster_path TEXT NULL,
          backdrop_path TEXT NULL,
          release_date TEXT NULL,
          added_at INTEGER NOT NULL
        )
      ''');
      raw.execute(
        "INSERT INTO watchlist VALUES (1, 'Dune', '', 8.0, NULL, NULL, NULL, "
        '1700000000)',
      );
      raw.execute('PRAGMA user_version = 1');
    },
  );
}

void main() {
  test('migration v1 -> v2 keeps the watchlist and adds reviews', () async {
    final db = AppDatabase(_versionOneDatabase());
    addTearDown(db.close);

    // Opening the database runs onUpgrade(from: 1, to: 2).
    final saved = await WatchlistRepository(db).watchAll().first;
    expect(saved.single.title, 'Dune');

    // The new reviews table exists and works.
    final reviews = ReviewRepository(db);
    await reviews.saveReview(
      movieId: 1,
      movieTitle: 'Dune',
      score: 9,
      comment: 'Still saved after the upgrade',
    );
    expect((await reviews.watchReview(1).first)!.score, 9);

    final version = await db
        .customSelect('PRAGMA user_version')
        .map((row) => row.read<int>('user_version'))
        .getSingle();
    expect(version, 2);
  });
}
