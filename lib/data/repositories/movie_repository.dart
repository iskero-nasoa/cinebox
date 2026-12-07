import '../api/models/movie_dto.dart';
import '../api/tmdb_api.dart';
import '../models/movie.dart';
import '../models/movie_mappers.dart';

/// The only place that talks to the movie API.
/// Notifiers depend on this class, never on Dio or TmdbApi directly.
class MovieRepository {
  MovieRepository(this._api);

  final TmdbApi _api;

  Future<List<Movie>> getTrending() async =>
      _toMovies((await _api.getTrending()).results);

  Future<List<Movie>> getPopular() async =>
      _toMovies((await _api.getPopular()).results);

  Future<List<Movie>> getTopRated() async =>
      _toMovies((await _api.getTopRated()).results);

  Future<List<Movie>> searchMovies(String query) async =>
      _toMovies((await _api.searchMovies(query)).results);

  Future<MovieDetails> getMovieDetails(int id) async =>
      (await _api.getMovieDetails(id)).toDomain();

  List<Movie> _toMovies(List<MovieDto> dtos) =>
      dtos.map((dto) => dto.toDomain()).toList();
}
