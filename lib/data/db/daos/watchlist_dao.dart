import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'watchlist_dao.g.dart';

@DriftAccessor(tables: [Watchlist])
class WatchlistDao extends DatabaseAccessor<AppDatabase>
    with _$WatchlistDaoMixin {
  WatchlistDao(super.attachedDatabase);

  Stream<List<WatchlistRow>> watchAll() => (select(watchlist)
        ..orderBy([(w) => OrderingTerm.desc(w.addedAt)]))
      .watch();

  Stream<bool> watchContains(int movieId) =>
      (select(watchlist)..where((w) => w.movieId.equals(movieId)))
          .watch()
          .map((rows) => rows.isNotEmpty);

  Future<WatchlistRow?> findById(int movieId) =>
      (select(watchlist)..where((w) => w.movieId.equals(movieId)))
          .getSingleOrNull();

  Future<void> upsert(WatchlistCompanion row) =>
      into(watchlist).insertOnConflictUpdate(row);

  Future<void> remove(int movieId) =>
      (delete(watchlist)..where((w) => w.movieId.equals(movieId))).go();
}
