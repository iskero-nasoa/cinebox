import 'package:json_annotation/json_annotation.dart';

import 'movie_dto.dart';

part 'movie_page_dto.g.dart';

/// One page of movies returned by list endpoints.
@JsonSerializable(fieldRename: FieldRename.snake, createToJson: false)
class MoviePageDto {
  const MoviePageDto({required this.page, required this.results});

  factory MoviePageDto.fromJson(Map<String, dynamic> json) =>
      _$MoviePageDtoFromJson(json);

  final int page;
  final List<MovieDto> results;
}
