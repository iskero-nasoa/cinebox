import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/network/error_message.dart';
import '../../core/widgets/async_views.dart';
import 'home_notifier.dart';
import 'widgets/movie_row.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final home = ref.watch(homeProvider);
    final notifier = ref.read(homeProvider.notifier);

    return Scaffold(
      appBar: AppBar(title: const Text('CineBox')),
      body: home.when(
        loading: () => const LoadingView(),
        error: (error, stackTrace) => ErrorView(
          message: friendlyErrorMessage(error),
          onRetry: notifier.retry,
        ),
        data: (state) {
          if (state.isEmpty) {
            return const EmptyView(
              icon: Icons.movie_filter_outlined,
              message: 'No movies to show right now.',
            );
          }
          return RefreshIndicator(
            onRefresh: () async {
              final ok = await notifier.refresh();
              if (!ok && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('You are offline. Showing saved movies.'),
                  ),
                );
              }
            },
            child: ListView(
              padding: const EdgeInsets.only(bottom: 24),
              children: [
                MovieRow(
                  title: 'Trending this week',
                  rowId: 'trending',
                  movies: state.trending,
                ),
                MovieRow(
                  title: 'Popular',
                  rowId: 'popular',
                  movies: state.popular,
                ),
                MovieRow(
                  title: 'Top rated',
                  rowId: 'top-rated',
                  movies: state.topRated,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
