/// The three rows on the Home screen. Stored in the database by [name].
enum MovieCategory {
  trending('Trending this week'),
  popular('Popular'),
  topRated('Top rated');

  const MovieCategory(this.label);

  final String label;

  static MovieCategory? fromName(String name) {
    for (final category in values) {
      if (category.name == name) return category;
    }
    return null;
  }
}
