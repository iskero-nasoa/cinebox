import 'package:cinebox/data/models/movie.dart';
import 'package:cinebox/data/models/movie_category.dart';
import 'package:cinebox/data/repositories/movie_repository.dart';

/// In-memory replacement for MovieRepository: no network, no database.
class FakeMovieRepository implements MovieRepository {
  FakeMovieRepository({this.movies = defaultMovies, this.error});

  /// What the "database" currently holds.
  final List<Movie> movies;

  /// When set, network calls (refresh, search, details) throw this error.
  final Object? error;

  int refreshCalls = 0;

  static const defaultMovies = [
    Movie(id: 1, title: 'Dune', overview: 'Desert planet.', rating: 8.1),
    Movie(id: 2, title: 'Arrival', overview: 'Aliens land.', rating: 7.9),
  ];

  @override
  Stream<Map<MovieCategory, List<Movie>>> watchHome() => Stream.value({
        for (final category in MovieCategory.values) category: movies,
      });

  @override
  Future<void> refreshHome() async {
    refreshCalls++;
    if (error != null) throw error!;
  }

  @override
  Future<List<Movie>> searchMovies(String query) async {
    if (error != null) throw error!;
    return movies
        .where((m) => m.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

  @override
  Future<MovieDetails> getMovieDetails(int id) async {
    if (error != null) throw error!;
    return MovieDetails(
      movie: movies.firstWhere((m) => m.id == id),
      genres: const ['Science Fiction'],
      runtime: 155,
    );
  }
}
