// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_page_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MoviePageDto _$MoviePageDtoFromJson(Map<String, dynamic> json) => MoviePageDto(
  page: (json['page'] as num).toInt(),
  results: (json['results'] as List<dynamic>)
      .map((e) => MovieDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);
