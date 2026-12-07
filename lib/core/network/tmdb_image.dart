/// Builds full image URLs for TMDB poster and backdrop paths.
abstract final class TmdbImage {
  static const _base = 'https://image.tmdb.org/t/p/';

  static String poster(String path) => '${_base}w342$path';

  static String backdrop(String path) => '${_base}w780$path';
}
