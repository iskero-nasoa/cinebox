import 'package:cinebox/data/db/app_database.dart';
import 'package:cinebox/data/models/movie_category.dart';
import 'package:cinebox/data/repositories/movie_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_tmdb_api.dart';

void main() {
  late AppDatabase db;
  late FakeTmdbApi api;
  late MovieRepository repository;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    api = FakeTmdbApi();
    repository = MovieRepository(api, db);
  });

  tearDown(() => db.close());

  test('refreshHome saves every category into the database', () async {
    await repository.refreshHome();

    final home = await repository.watchHome().first;
    expect(home[MovieCategory.trending]!.single.title, 'Dune');
    expect(home[MovieCategory.popular]!.single.title, 'Arrival');
    expect(home[MovieCategory.topRated]!.single.title, 'Interstellar');
  });

  test('details fall back to the cached movie when offline', () async {
    await repository.refreshHome();
    api.offline = true;

    // 'Dune' has id 4 in FakeTmdbApi (id = title length).
    final details = await repository.getMovieDetails(4);

    expect(details.movie.title, 'Dune');
    expect(details.genres, isEmpty);
  });
}
