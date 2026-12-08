import 'package:cinebox/data/db/app_database.dart';
import 'package:cinebox/data/models/movie.dart';
import 'package:cinebox/data/repositories/watchlist_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  late WatchlistRepository repository;

  const dune = Movie(id: 1, title: 'Dune', overview: '', rating: 8);

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repository = WatchlistRepository(db);
  });

  tearDown(() => db.close());

  test('a saved movie appears in the reactive list', () async {
    await repository.add(dune);

    final movies = await repository.watchAll().first;
    expect(movies.single.title, 'Dune');
    expect(await repository.watchIsSaved(1).first, isTrue);
  });

  test('removing a movie updates the list', () async {
    await repository.add(dune);
    await repository.remove(1);

    expect(await repository.watchAll().first, isEmpty);
    expect(await repository.watchIsSaved(1).first, isFalse);
  });
}
