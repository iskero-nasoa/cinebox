import 'package:cinebox/data/models/movie.dart';
import 'package:cinebox/data/repositories/movie_repository.dart';

/// In-memory replacement for MovieRepository: no network in tests.
class FakeMovieRepository implements MovieRepository {
  FakeMovieRepository({this.movies = defaultMovies, this.error});

  final List<Movie> movies;

  /// When set, every call throws this error.
  final Object? error;

  int calls = 0;

  static const defaultMovies = [
    Movie(id: 1, title: 'Dune', overview: 'Desert planet.', rating: 8.1),
    Movie(id: 2, title: 'Arrival', overview: 'Aliens land.', rating: 7.9),
  ];

  Future<List<Movie>> _list() async {
    calls++;
    if (error != null) throw error!;
    return movies;
  }

  @override
  Future<List<Movie>> getTrending() => _list();

  @override
  Future<List<Movie>> getPopular() => _list();

  @override
  Future<List<Movie>> getTopRated() => _list();

  @override
  Future<List<Movie>> searchMovies(String query) async {
    final all = await _list();
    return all
        .where((m) => m.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  @override
  Future<MovieDetails> getMovieDetails(int id) async {
    calls++;
    if (error != null) throw error!;
    return MovieDetails(
      movie: movies.firstWhere((m) => m.id == id),
      genres: const ['Science Fiction'],
      runtime: 155,
    );
  }
}
