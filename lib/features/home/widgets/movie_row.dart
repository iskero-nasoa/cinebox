import 'package:material_ui/material_ui.dart';

import '../../../data/models/movie.dart';
import '../../../core/widgets/movie_card.dart';

/// A titled horizontal list of posters, like a Netflix row.
class MovieRow extends StatelessWidget {
  const MovieRow({
    super.key,
    required this.title,
    required this.rowId,
    required this.movies,
  });

  final String title;
  final String rowId;
  final List<Movie> movies;

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Text(title, style: Theme.of(context).textTheme.titleLarge),
        ),
        SizedBox(
          height: 230,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: movies.length,
            separatorBuilder: (context, index) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final movie = movies[index];
              return MovieCard(
                movie: movie,
                heroTag: 'poster-$rowId-${movie.id}',
              );
            },
          ),
        ),
      ],
    );
  }
}
