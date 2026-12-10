import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/router/app_router.dart';
import '../../data/models/movie.dart';
import 'movie_review_notifier.dart';

/// Shows the user's review on the details screen, or a button to write one.
class MyReviewSection extends ConsumerWidget {
  const MyReviewSection({super.key, required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final review = ref.watch(movieReviewProvider(movie.id)).value;
    final theme = Theme.of(context);

    void openForm() =>
        context.push(AppRoutes.review(movie.id), extra: movie.title);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('My review', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        if (review == null)
          OutlinedButton.icon(
            onPressed: openForm,
            icon: const Icon(Icons.rate_review_outlined),
            label: const Text('Write a review'),
          )
        else
          Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: theme.colorScheme.primaryContainer,
                foregroundColor: theme.colorScheme.onPrimaryContainer,
                child: Text('${review.score}'),
              ),
              title: Text(review.comment),
              subtitle: Text(_formatDate(review.updatedAt)),
              trailing: IconButton(
                tooltip: 'Edit review',
                icon: const Icon(Icons.edit_outlined),
                onPressed: openForm,
              ),
            ),
          ),
      ],
    );
  }

  static String _formatDate(DateTime date) {
    String two(int n) => n.toString().padLeft(2, '0');
    return '${two(date.day)}.${two(date.month)}.${date.year}';
  }
}
