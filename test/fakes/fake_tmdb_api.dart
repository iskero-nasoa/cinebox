import 'package:cinebox/data/api/models/movie_details_dto.dart';
import 'package:cinebox/data/api/models/movie_dto.dart';
import 'package:cinebox/data/api/models/movie_page_dto.dart';
import 'package:cinebox/data/api/tmdb_api.dart';
import 'package:dio/dio.dart';

/// Fake TMDB API: returns fixed data, or fails like a phone without internet.
class FakeTmdbApi implements TmdbApi {
  bool offline = false;

  MoviePageDto _page(String title) => MoviePageDto(
        page: 1,
        results: [MovieDto(id: title.length, title: title, voteAverage: 7)],
      );

  Future<T> _answer<T>(T value) async {
    if (offline) {
      throw DioException(
        requestOptions: RequestOptions(path: '/'),
        type: DioExceptionType.connectionError,
      );
    }
    return value;
  }

  @override
  Future<MoviePageDto> getTrending() => _answer(_page('Dune'));

  @override
  Future<MoviePageDto> getPopular() => _answer(_page('Arrival'));

  @override
  Future<MoviePageDto> getTopRated() => _answer(_page('Interstellar'));

  @override
  Future<MoviePageDto> searchMovies(String query) => _answer(_page(query));

  @override
  Future<MovieDetailsDto> getMovieDetails(int id) =>
      _answer(MovieDetailsDto(id: id, title: 'Details $id'));
}
