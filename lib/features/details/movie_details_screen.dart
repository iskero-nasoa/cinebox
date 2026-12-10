import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/network/error_message.dart';
import '../../core/network/tmdb_image.dart';
import '../../core/widgets/async_views.dart';
import '../../core/widgets/poster_image.dart';
import '../../data/models/movie.dart';
import '../review/my_review_section.dart';
import 'movie_details_notifier.dart';
import 'watchlist_button.dart';

class MovieDetailsScreen extends ConsumerWidget {
  const MovieDetailsScreen({super.key, required this.movieId, this.heroTag});

  final int movieId;
  final String? heroTag;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final details = ref.watch(movieDetailsProvider(movieId));

    return Scaffold(
      body: details.when(
        loading: () => Scaffold(appBar: AppBar(), body: const LoadingView()),
        error: (error, stackTrace) => Scaffold(
          appBar: AppBar(),
          body: ErrorView(
            message: friendlyErrorMessage(error),
            onRetry: ref.read(movieDetailsProvider(movieId).notifier).retry,
          ),
        ),
        data: (data) => _DetailsContent(
          details: data,
          heroTag: heroTag ?? 'poster-details-$movieId',
        ),
      ),
    );
  }
}

class _DetailsContent extends StatelessWidget {
  const _DetailsContent({required this.details, required this.heroTag});

  final MovieDetails details;
  final String heroTag;

  @override
  Widget build(BuildContext context) {
    final movie = details.movie;
    final theme = Theme.of(context);
    final backdrop = movie.backdropPath;
    final poster = movie.posterPath;

    final facts = [
      if (movie.year != null) movie.year!,
      if (details.runtime != null && details.runtime! > 0)
        '${details.runtime} min',
      '★ ${movie.rating.toStringAsFixed(1)}',
    ].join('  ·  ');

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 240,
          flexibleSpace: FlexibleSpaceBar(
            background: PosterImage(
              url: backdrop == null ? null : TmdbImage.backdrop(backdrop),
            ),
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.all(16),
          sliver: SliverList.list(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 110,
                    height: 165,
                    child: Hero(
                      tag: heroTag,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Semantics(
                          image: true,
                          label: 'Poster of ${movie.title}',
                          child: PosterImage(
                            url: poster == null ? null : TmdbImage.poster(poster),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(movie.title, style: theme.textTheme.headlineSmall),
                        const SizedBox(height: 8),
                        Text(facts, style: theme.textTheme.bodyMedium),
                        if (details.tagline != null) ...[
                          const SizedBox(height: 8),
                          Text(
                            details.tagline!,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              fontStyle: FontStyle.italic,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerLeft,
                child: WatchlistButton(movie: movie),
              ),
              const SizedBox(height: 16),
              if (details.genres.isNotEmpty)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final genre in details.genres) Chip(label: Text(genre)),
                  ],
                ),
              const SizedBox(height: 16),
              Text('Overview', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(
                movie.overview.isEmpty
                    ? 'No description available.'
                    : movie.overview,
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              MyReviewSection(movie: movie),
            ],
          ),
        ),
      ],
    );
  }
}
