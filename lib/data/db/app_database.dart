import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'daos/movies_dao.dart';
import 'daos/reviews_dao.dart';
import 'daos/watchlist_dao.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Movies, Watchlist, Reviews],
  daos: [MoviesDao, WatchlistDao, ReviewsDao],
)
class AppDatabase extends _$AppDatabase {
  /// Pass an [executor] in tests (for example an in-memory database).
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'cinebox'));

  /// v1: movies + watchlist
  /// v2: adds the reviews table
  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (migrator) => migrator.createAll(),
        onUpgrade: (migrator, from, to) async {
          if (from < 2) {
            // Existing users keep their cache and watchlist;
            // only the new table is created.
            await migrator.createTable(reviews);
          }
        },
      );
}
