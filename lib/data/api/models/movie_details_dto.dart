import 'package:json_annotation/json_annotation.dart';

part 'movie_details_dto.g.dart';

@JsonSerializable(createToJson: false)
class GenreDto {
  const GenreDto({required this.id, required this.name});

  factory GenreDto.fromJson(Map<String, dynamic> json) =>
      _$GenreDtoFromJson(json);

  final int id;
  final String name;
}

/// Full movie information from the /movie/{id} endpoint.
@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class MovieDetailsDto {
  const MovieDetailsDto({
    required this.id,
    required this.title,
    this.overview,
    this.posterPath,
    this.backdropPath,
    this.voteAverage,
    this.releaseDate,
    this.runtime,
    this.tagline,
    this.genres = const [],
  });

  factory MovieDetailsDto.fromJson(Map<String, dynamic> json) =>
      _$MovieDetailsDtoFromJson(json);

  final int id;
  final String title;
  final String? overview;
  final String? posterPath;
  final String? backdropPath;
  final double? voteAverage;
  final String? releaseDate;
  final int? runtime;
  final String? tagline;
  final List<GenreDto> genres;
}
