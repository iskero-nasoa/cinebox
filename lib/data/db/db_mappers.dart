import 'package:drift/drift.dart';

import '../models/movie.dart';
import '../models/movie_category.dart';
import '../models/review.dart';
import 'app_database.dart';

extension MovieRowMapper on MovieRow {
  Movie toDomain() => Movie(
        id: id,
        title: title,
        overview: overview,
        rating: rating,
        posterPath: posterPath,
        backdropPath: backdropPath,
        releaseDate: releaseDate,
      );
}

extension WatchlistRowMapper on WatchlistRow {
  Movie toDomain() => Movie(
        id: movieId,
        title: title,
        overview: overview,
        rating: rating,
        posterPath: posterPath,
        backdropPath: backdropPath,
        releaseDate: releaseDate,
      );
}

extension MovieToDb on Movie {
  MoviesCompanion toCacheRow(MovieCategory category, int position) =>
      MoviesCompanion.insert(
        id: id,
        category: category.name,
        position: position,
        title: title,
        overview: overview,
        rating: rating,
        posterPath: Value(posterPath),
        backdropPath: Value(backdropPath),
        releaseDate: Value(releaseDate),
        updatedAt: DateTime.now(),
      );

  WatchlistCompanion toWatchlistRow() => WatchlistCompanion.insert(
        movieId: Value(id),
        title: title,
        overview: overview,
        rating: rating,
        posterPath: Value(posterPath),
        backdropPath: Value(backdropPath),
        releaseDate: Value(releaseDate),
        addedAt: DateTime.now(),
      );
}

extension ReviewRowMapper on ReviewRow {
  Review toDomain() => Review(
        movieId: movieId,
        movieTitle: movieTitle,
        score: score,
        comment: comment,
        createdAt: createdAt,
        updatedAt: updatedAt,
      );
}
