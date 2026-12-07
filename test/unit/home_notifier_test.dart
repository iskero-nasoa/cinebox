import 'package:cinebox/di/providers.dart';
import 'package:cinebox/features/home/home_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fakes/fake_movie_repository.dart';

void main() {
  test('HomeNotifier loads all three rows from the repository', () async {
    final repo = FakeMovieRepository();
    final container = ProviderContainer(
      overrides: [movieRepositoryProvider.overrideWithValue(repo)],
    );
    addTearDown(container.dispose);

    final state = await container.read(homeProvider.future);

    expect(state.trending, hasLength(2));
    expect(state.popular.first.title, 'Dune');
    expect(state.topRated, hasLength(2));
    expect(repo.calls, 3);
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
