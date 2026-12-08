import 'dart:async';

import 'package:cinebox/data/models/movie.dart';
import 'package:cinebox/data/repositories/watchlist_repository.dart';

/// In-memory watchlist that behaves like the reactive database query.
class FakeWatchlistRepository implements WatchlistRepository {
  FakeWatchlistRepository([List<Movie> initial = const []])
      : _movies = [...initial];

  final List<Movie> _movies;
  final _changes = StreamController<List<Movie>>.broadcast();

  @override
  Stream<List<Movie>> watchAll() async* {
    yield List.of(_movies);
    yield* _changes.stream;
  }

  @override
  Stream<bool> watchIsSaved(int movieId) =>
      watchAll().map((movies) => movies.any((m) => m.id == movieId));

  @override
  Future<void> add(Movie movie) async {
    _movies
      ..removeWhere((m) => m.id == movie.id)
      ..insert(0, movie);
    _changes.add(List.of(_movies));
  }

  @override
  Future<void> remove(int movieId) async {
    _movies.removeWhere((m) => m.id == movieId);
    _changes.add(List.of(_movies));
  }
}
