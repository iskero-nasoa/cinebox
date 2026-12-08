import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'daos/movies_dao.dart';
import 'daos/watchlist_dao.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [Movies, Watchlist], daos: [MoviesDao, WatchlistDao])
class AppDatabase extends _$AppDatabase {
  /// Pass an [executor] in tests (for example an in-memory database).
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'cinebox'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (migrator) => migrator.createAll(),
      );
}
