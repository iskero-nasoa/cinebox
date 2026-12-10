import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/api/tmdb_api.dart';
import '../data/db/app_database.dart';
import '../data/repositories/movie_repository.dart';
import '../data/repositories/review_repository.dart';
import '../data/repositories/settings_repository.dart';
import '../data/repositories/watchlist_repository.dart';

/// Riverpod providers are the app's dependency-injection graph.
/// UI code never constructs these objects itself.

/// Passed at build time: flutter run --dart-define-from-file=env.json
const _tmdbToken = String.fromEnvironment('TMDB_TOKEN');

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in main()',
  ),
);

final settingsRepositoryProvider = Provider<SettingsRepository>(
  (ref) => SettingsRepository(ref.watch(sharedPreferencesProvider)),
);

final dioProvider = Provider<Dio>((ref) {
  return Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 15),
      headers: {
        'Authorization': 'Bearer $_tmdbToken',
        'Accept': 'application/json',
      },
    ),
  );
});

final tmdbApiProvider = Provider<TmdbApi>(
  (ref) => TmdbApi(ref.watch(dioProvider)),
);

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final movieRepositoryProvider = Provider<MovieRepository>(
  (ref) => MovieRepository(
    ref.watch(tmdbApiProvider),
    ref.watch(appDatabaseProvider),
  ),
);

final watchlistRepositoryProvider = Provider<WatchlistRepository>(
  (ref) => WatchlistRepository(ref.watch(appDatabaseProvider)),
);

final reviewRepositoryProvider = Provider<ReviewRepository>(
  (ref) => ReviewRepository(ref.watch(appDatabaseProvider)),
);
