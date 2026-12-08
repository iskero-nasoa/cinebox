import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/network/error_message.dart';
import '../../core/widgets/async_views.dart';
import '../../core/widgets/movie_card.dart';
import 'my_list_notifier.dart';

class MyListScreen extends ConsumerWidget {
  const MyListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myList = ref.watch(myListProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('My List')),
      body: myList.when(
        loading: () => const LoadingView(),
        error: (error, stackTrace) => ErrorView(
          message: friendlyErrorMessage(error),
          onRetry: () => ref.invalidate(myListProvider),
        ),
        data: (movies) {
          if (movies.isEmpty) {
            return const EmptyView(
              icon: Icons.bookmark_border,
              message: 'Your list is empty.\n'
                  'Open a movie and tap "Add to My List".',
            );
          }
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 160,
              childAspectRatio: 0.55,
              crossAxisSpacing: 12,
              mainAxisSpacing: 16,
            ),
            itemCount: movies.length,
            itemBuilder: (context, index) {
              final movie = movies[index];
              return MovieCard(
                movie: movie,
                heroTag: 'poster-my-list-${movie.id}',
              );
            },
          );
        },
      ),
    );
  }
}
