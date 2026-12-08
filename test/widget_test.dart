import 'package:cinebox/app.dart';
import 'package:cinebox/di/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fakes/fake_movie_repository.dart';
import 'fakes/fake_watchlist_repository.dart';

Future<void> _pumpApp(
  WidgetTester tester,
  FakeMovieRepository repo, {
  FakeWatchlistRepository? watchlist,
}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        sharedPreferencesProvider.overrideWithValue(prefs),
        movieRepositoryProvider.overrideWithValue(repo),
        watchlistRepositoryProvider.overrideWithValue(
          watchlist ?? FakeWatchlistRepository(),
        ),
      ],
      child: const CineBoxApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows the four bottom navigation tabs', (tester) async {
    await _pumpApp(tester, FakeMovieRepository());

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Search'), findsWidgets);
    expect(find.text('My List'), findsWidgets);
    expect(find.text('Settings'), findsWidgets);
  });

  testWidgets('Settings tab shows the theme switch', (tester) async {
    await _pumpApp(tester, FakeMovieRepository());

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.byType(SegmentedButton<ThemeMode>), findsOneWidget);
    expect(find.text('Dark'), findsOneWidget);
  });

  testWidgets('Home shows movie rows from the repository', (tester) async {
    await _pumpApp(tester, FakeMovieRepository());

    expect(find.text('Trending this week'), findsOneWidget);
    expect(find.text('Dune'), findsWidgets);
  });

  testWidgets('Home shows the empty state when there are no movies',
      (tester) async {
    await _pumpApp(tester, FakeMovieRepository(movies: const []));

    expect(find.text('No movies to show right now.'), findsOneWidget);
  });

  testWidgets('My List shows the empty state', (tester) async {
    await _pumpApp(tester, FakeMovieRepository());

    await tester.tap(find.byIcon(Icons.bookmark_border));
    await tester.pumpAndSettle();

    expect(find.textContaining('Your list is empty'), findsOneWidget);
  });

  testWidgets('My List shows saved movies', (tester) async {
    await _pumpApp(
      tester,
      FakeMovieRepository(),
      watchlist: FakeWatchlistRepository(FakeMovieRepository.defaultMovies),
    );

    await tester.tap(find.byIcon(Icons.bookmark_border));
    await tester.pumpAndSettle();

    expect(find.byType(GridView), findsOneWidget);
    expect(find.text('Arrival'), findsOneWidget);
  });
}
