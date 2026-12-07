import 'package:cinebox/data/api/models/movie_details_dto.dart';
import 'package:cinebox/data/api/models/movie_page_dto.dart';
import 'package:cinebox/data/models/movie_mappers.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('parses TMDB JSON and maps it to a Movie', () {
    final page = MoviePageDto.fromJson({
      'page': 1,
      'results': [
        {
          'id': 42,
          'title': 'Interstellar',
          'overview': 'Space travel.',
          'poster_path': '/poster.jpg',
          'vote_average': 8.4,
          'release_date': '2014-11-05',
        },
      ],
    });

    final movie = page.results.single.toDomain();

    expect(movie.id, 42);
    expect(movie.posterPath, '/poster.jpg');
    expect(movie.rating, 8.4);
    expect(movie.year, '2014');
  });

  test('missing optional fields get safe defaults', () {
    final details = MovieDetailsDto.fromJson({
      'id': 7,
      'title': 'Unknown',
      'tagline': '',
    }).toDomain();

    expect(details.movie.overview, '');
    expect(details.movie.rating, 0);
    expect(details.movie.year, isNull);
    expect(details.tagline, isNull);
    expect(details.genres, isEmpty);
  });
}
