import 'package:cinebox/di/providers.dart';
import 'package:cinebox/features/home/home_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_movie_repository.dart';

/// Riverpod 3 pauses providers nobody listens to, so the test subscribes
/// with `listen` (like a screen would) and then reads the first value.
Future<HomeState> _loadHome(FakeMovieRepository repo) {
  final container = ProviderContainer(
    overrides: [movieRepositoryProvider.overrideWithValue(repo)],
    retry: (retryCount, error) => null, // no automatic retries in tests
  );
  addTearDown(container.dispose);
  final subscription = container.listen(homeProvider.future, (_, _) {});
  return subscription.read();
}

void main() {
  test('shows saved movies and refreshes them in the background', () async {
    final repo = FakeMovieRepository();
    final state = await _loadHome(repo);
    await Future<void>.delayed(Duration.zero);

    expect(state.trending, hasLength(2));
    expect(state.popular.first.title, 'Dune');
    expect(repo.refreshCalls, 1);
  });

  test('offline with saved movies still shows them', () async {
    final repo = FakeMovieRepository(error: StateError('offline'));
    final state = await _loadHome(repo);

    expect(state.isEmpty, isFalse);
  });

  test('offline with nothing saved ends in the error state', () async {
    final repo = FakeMovieRepository(
      movies: const [],
      error: StateError('offline'),
    );
    await expectLater(_loadHome(repo), throwsA(isA<StateError>()));
  });

  test('HomeState.isEmpty is true only when every row is empty', () {
    const empty = HomeState(trending: [], popular: [], topRated: []);
    const notEmpty = HomeState(
      trending: FakeMovieRepository.defaultMovies,
      popular: [],
      topRated: [],
    );

    expect(empty.isEmpty, isTrue);
    expect(notEmpty.isEmpty, isFalse);
  });
}
