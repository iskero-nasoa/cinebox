import '../db/app_database.dart';
import '../db/db_mappers.dart';
import '../models/movie.dart';

/// "My List": stored only in the local database.
class WatchlistRepository {
  WatchlistRepository(this._db);

  final AppDatabase _db;

  Stream<List<Movie>> watchAll() => _db.watchlistDao
      .watchAll()
      .map((rows) => rows.map((row) => row.toDomain()).toList());

  Stream<bool> watchIsSaved(int movieId) =>
      _db.watchlistDao.watchContains(movieId);

  Future<void> add(Movie movie) => _db.watchlistDao.upsert(movie.toWatchlistRow());

  Future<void> remove(int movieId) => _db.watchlistDao.remove(movieId);
}
