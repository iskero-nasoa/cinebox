import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/network/error_message.dart';
import '../../core/widgets/async_views.dart';
import '../../data/models/review.dart';
import 'movie_review_notifier.dart';

/// Form that creates a review or edits the existing one.
class ReviewFormScreen extends ConsumerStatefulWidget {
  const ReviewFormScreen({
    super.key,
    required this.movieId,
    required this.movieTitle,
  });

  final int movieId;
  final String movieTitle;

  @override
  ConsumerState<ReviewFormScreen> createState() => _ReviewFormScreenState();
}

class _ReviewFormScreenState extends ConsumerState<ReviewFormScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _commentController;
  double _score = 7;
  bool _filledFromExisting = false;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _commentController = TextEditingController();
  }

  @override
  void dispose() {
    // Controllers hold resources and must be released with the screen.
    _commentController.dispose();
    super.dispose();
  }

  /// When editing, copy the saved review into the form once.
  void _fillOnce(Review? review) {
    if (_filledFromExisting || review == null) return;
    _filledFromExisting = true;
    _score = review.score.toDouble();
    _commentController.text = review.comment;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await ref.read(movieReviewProvider(widget.movieId).notifier).save(
            movieTitle: widget.movieTitle,
            score: _score.round(),
            comment: _commentController.text,
          );
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Review saved')));
      context.pop();
    } catch (_) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save the review.')),
      );
    }
  }

  Future<void> _delete() async {
    await ref.read(movieReviewProvider(widget.movieId).notifier).delete();
    if (!mounted) return;
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Review deleted')));
    context.pop();
  }

  @override
  Widget build(BuildContext context) {
    final review = ref.watch(movieReviewProvider(widget.movieId));
    final existing = review.value;

    return Scaffold(
      appBar: AppBar(
        title: Text(existing == null ? 'Write a review' : 'Edit review'),
        actions: [
          if (existing != null)
            IconButton(
              tooltip: 'Delete review',
              icon: const Icon(Icons.delete_outline),
              onPressed: _saving ? null : _delete,
            ),
        ],
      ),
      body: review.when(
        loading: () => const LoadingView(),
        error: (error, stackTrace) => ErrorView(
          message: friendlyErrorMessage(error),
          onRetry: () => ref.invalidate(movieReviewProvider(widget.movieId)),
        ),
        data: (data) {
          _fillOnce(data);
          return _buildForm(context);
        },
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    final theme = Theme.of(context);
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(widget.movieTitle, style: theme.textTheme.titleLarge),
          const SizedBox(height: 24),
          Text(
            'Your score: ${_score.round()} / ${Review.maxScore}',
            style: theme.textTheme.titleMedium,
          ),
          Slider(
            value: _score,
            min: Review.minScore.toDouble(),
            max: Review.maxScore.toDouble(),
            divisions: Review.maxScore - Review.minScore,
            label: _score.round().toString(),
            semanticFormatterCallback: (value) => 'Score ${value.round()}',
            onChanged: (value) => setState(() => _score = value),
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _commentController,
            maxLines: 6,
            maxLength: Review.maxCommentLength,
            textCapitalization: TextCapitalization.sentences,
            decoration: const InputDecoration(
              labelText: 'Your review',
              hintText: 'What did you think?',
              border: OutlineInputBorder(),
              alignLabelWithHint: true,
            ),
            validator: (value) => Review.validateComment(value ?? ''),
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _saving ? null : _save,
            icon: const Icon(Icons.check),
            label: Text(_saving ? 'Saving...' : 'Save review'),
          ),
        ],
      ),
    );
  }
}
