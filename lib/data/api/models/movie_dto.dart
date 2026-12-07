import 'package:json_annotation/json_annotation.dart';

part 'movie_dto.g.dart';

/// A movie as TMDB returns it in lists (trending, popular, search...).
@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class MovieDto {
  const MovieDto({
    required this.id,
    required this.title,
    this.overview,
    this.posterPath,
    this.backdropPath,
    this.voteAverage,
    this.releaseDate,
  });

  factory MovieDto.fromJson(Map<String, dynamic> json) =>
      _$MovieDtoFromJson(json);

  final int id;
  final String title;
  final String? overview;
  final String? posterPath;
  final String? backdropPath;
  final double? voteAverage;
  final String? releaseDate;
}
