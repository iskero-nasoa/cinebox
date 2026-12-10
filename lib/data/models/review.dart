/// The user's review of one movie.
class Review {
  const Review({
    required this.movieId,
    required this.movieTitle,
    required this.score,
    required this.comment,
    required this.createdAt,
    required this.updatedAt,
  });

  static const minScore = 1;
  static const maxScore = 10;
  static const maxCommentLength = 500;

  final int movieId;
  final String movieTitle;
  final int score;
  final String comment;
  final DateTime createdAt;
  final DateTime updatedAt;

  /// Validation lives in the model, not in the UI,
  /// so the form and the repository use the same rules.
  static String? validateComment(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return 'Please write a few words.';
    if (trimmed.length > maxCommentLength) {
      return 'Keep it under $maxCommentLength characters.';
    }
    return null;
  }

  static bool isValidScore(int score) =>
      score >= minScore && score <= maxScore;
}
