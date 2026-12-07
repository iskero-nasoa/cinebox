import '../api/models/movie_details_dto.dart';
import '../api/models/movie_dto.dart';
import 'movie.dart';

/// Extensions convert API objects (DTOs) into domain models,
/// so the rest of the app never sees raw JSON shapes.
extension MovieDtoMapper on MovieDto {
  Movie toDomain() => Movie(
        id: id,
        title: title,
        overview: overview ?? '',
        rating: voteAverage ?? 0,
        posterPath: posterPath,
        backdropPath: backdropPath,
        releaseDate: releaseDate,
      );
}

extension MovieDetailsDtoMapper on MovieDetailsDto {
  MovieDetails toDomain() => MovieDetails(
        movie: Movie(
          id: id,
          title: title,
          overview: overview ?? '',
          rating: voteAverage ?? 0,
          posterPath: posterPath,
          backdropPath: backdropPath,
          releaseDate: releaseDate,
        ),
        genres: genres.map((g) => g.name).toList(),
        runtime: runtime,
        tagline: (tagline == null || tagline!.isEmpty) ? null : tagline,
      );
}
