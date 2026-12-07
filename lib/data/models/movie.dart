/// Domain model used by the UI. It does not depend on JSON or the database.
class Movie {
  const Movie({
    required this.id,
    required this.title,
    required this.overview,
    required this.rating,
    this.posterPath,
    this.backdropPath,
    this.releaseDate,
  });

  final int id;
  final String title;
  final String overview;
  final double rating;
  final String? posterPath;
  final String? backdropPath;
  final String? releaseDate;

  /// "2024" from "2024-05-17", or null when the date is unknown.
  String? get year {
    final date = releaseDate;
    if (date == null || date.length < 4) return null;
    return date.substring(0, 4);
  }
}

class MovieDetails {
  const MovieDetails({
    required this.movie,
    required this.genres,
    this.runtime,
    this.tagline,
  });

  final Movie movie;
  final List<String> genres;
  final int? runtime;
  final String? tagline;
}
