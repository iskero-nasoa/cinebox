import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/movie.dart';
import '../network/tmdb_image.dart';
import '../router/app_router.dart';
import 'poster_image.dart';

class MovieCard extends StatelessWidget {
  const MovieCard({
    super.key,
    required this.movie,
    required this.heroTag,
    this.width = 130,
  });

  final Movie movie;

  /// Unique per row, because the same movie can appear in two rows.
  final String heroTag;

  /// Fixed width for horizontal rows; a grid cell overrides it anyway.
  final double width;

  @override
  Widget build(BuildContext context) {
    final path = movie.posterPath;
    return Semantics(
      button: true,
      label: '${movie.title}, rating ${movie.rating.toStringAsFixed(1)}',
      excludeSemantics: true,
      child: SizedBox(
        width: width,
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () => context.push(AppRoutes.movie(movie.id), extra: heroTag),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Hero(
                  tag: heroTag,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: PosterImage(
                      url: path == null ? null : TmdbImage.poster(path),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                movie.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
