import 'package:drift/drift.dart';

import '../app_database.dart';
import '../tables.dart';

part 'movies_dao.g.dart';

@DriftAccessor(tables: [Movies])
class MoviesDao extends DatabaseAccessor<AppDatabase> with _$MoviesDaoMixin {
  MoviesDao(super.attachedDatabase);

  /// Reactive query: emits again every time the movies table changes.
  Stream<List<MovieRow>> watchAll() =>
      (select(movies)..orderBy([(m) => OrderingTerm.asc(m.position)])).watch();

  Future<MovieRow?> findById(int id) =>
      (select(movies)
            ..where((m) => m.id.equals(id))
            ..limit(1))
          .getSingleOrNull();

  /// Replaces every category in one transaction, so the UI updates once.
  Future<void> replaceAll(Map<String, List<MoviesCompanion>> byCategory) {
    return transaction(() async {
      for (final entry in byCategory.entries) {
        await (delete(movies)..where((m) => m.category.equals(entry.key)))
            .go();
        await batch(
          (b) => b.insertAll(
            movies,
            entry.value,
            mode: InsertMode.insertOrReplace,
          ),
        );
      }
    });
  }
}
