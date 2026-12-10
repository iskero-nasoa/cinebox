import 'package:drift/drift.dart';

/// Movies cached from the API for the Home rows.
/// The same movie can be in several categories, so the key is (id, category).
@DataClassName('MovieRow')
class Movies extends Table {
  IntColumn get id => integer()();
  TextColumn get category => text()();
  IntColumn get position => integer()();
  TextColumn get title => text()();
  TextColumn get overview => text()();
  RealColumn get rating => real()();
  TextColumn get posterPath => text().nullable()();
  TextColumn get backdropPath => text().nullable()();
  TextColumn get releaseDate => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id, category};
}

/// Movies the user saved to "My List".
/// A copy of the movie is stored, so the list works fully offline.
@DataClassName('WatchlistRow')
class Watchlist extends Table {
  IntColumn get movieId => integer()();
  TextColumn get title => text()();
  TextColumn get overview => text()();
  RealColumn get rating => real()();
  TextColumn get posterPath => text().nullable()();
  TextColumn get backdropPath => text().nullable()();
  TextColumn get releaseDate => text().nullable()();
  DateTimeColumn get addedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {movieId};
}

/// The user's own review of a movie (added in schema version 2).
/// One review per movie, so movieId is unique.
@DataClassName('ReviewRow')
class Reviews extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get movieId => integer().unique()();
  TextColumn get movieTitle => text()();
  // drift's way to declare a CHECK constraint refers to the column itself;
  // it is only read by the code generator, so it is not real recursion.
  // ignore: recursive_getters
  IntColumn get score => integer().check(score.isBetweenValues(1, 10))();
  TextColumn get comment => text()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();
}
