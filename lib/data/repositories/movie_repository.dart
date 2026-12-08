import 'package:dio/dio.dart';

import '../api/models/movie_dto.dart';
import '../api/models/movie_page_dto.dart';
import '../api/tmdb_api.dart';
import '../db/app_database.dart';
import '../db/db_mappers.dart';
import '../models/movie.dart';
import '../models/movie_category.dart';
import '../models/movie_mappers.dart';

/// Offline-first movie data.
/// The UI only reads from the database; [refreshHome] fetches from the API
/// and writes into the database, which then updates the UI by itself.
class MovieRepository {
  MovieRepository(this._api, this._db);

  final TmdbApi _api;
  final AppDatabase _db;

  Stream<Map<MovieCategory, List<Movie>>> watchHome() {
    return _db.moviesDao.watchAll().map((rows) {
      final result = {
        for (final category in MovieCategory.values) category: <Movie>[],
      };
      for (final row in rows) {
        final category = MovieCategory.fromName(row.category);
        if (category != null) result[category]!.add(row.toDomain());
      }
      return result;
    });
  }

  Future<void> refreshHome() async {
    final pages = await Future.wait(MovieCategory.values.map(_fetch));
    final byCategory = <String, List<MoviesCompanion>>{};
    for (var i = 0; i < MovieCategory.values.length; i++) {
      final category = MovieCategory.values[i];
      final movies = _toMovies(pages[i].results);
      byCategory[category.name] = [
        for (var p = 0; p < movies.length; p++)
          movies[p].toCacheRow(category, p),
      ];
    }
    await _db.moviesDao.replaceAll(byCategory);
  }

  Future<List<Movie>> searchMovies(String query) async =>
      _toMovies((await _api.searchMovies(query)).results);

  /// Tries the API first. Offline, it falls back to the cached copy
  /// (without genres and runtime) so details still open in airplane mode.
  Future<MovieDetails> getMovieDetails(int id) async {
    try {
      return (await _api.getMovieDetails(id)).toDomain();
    } on DioException {
      final cached = await _db.moviesDao.findById(id);
      final saved = await _db.watchlistDao.findById(id);
      final movie = cached?.toDomain() ?? saved?.toDomain();
      if (movie == null) rethrow;
      return MovieDetails(movie: movie, genres: const []);
    }
  }

  Future<MoviePageDto> _fetch(MovieCategory category) => switch (category) {
        MovieCategory.trending => _api.getTrending(),
        MovieCategory.popular => _api.getPopular(),
        MovieCategory.topRated => _api.getTopRated(),
      };

  List<Movie> _toMovies(List<MovieDto> dtos) =>
      dtos.map((dto) => dto.toDomain()).toList();
}
