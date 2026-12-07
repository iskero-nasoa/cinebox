import 'package:cinebox/data/repositories/settings_repository.dart';
import 'package:cinebox/di/providers.dart';
import 'package:cinebox/features/settings/theme_mode_notifier.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('SettingsRepository defaults to system theme', () async {
    SharedPreferences.setMockInitialValues({});
    final repo = SettingsRepository(await SharedPreferences.getInstance());

    expect(repo.loadThemeMode(), ThemeMode.system);
  });

  test('ThemeModeNotifier saves the chosen theme', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final container = ProviderContainer(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
    );
    addTearDown(container.dispose);

    await container.read(themeModeProvider.notifier).setThemeMode(ThemeMode.dark);

    expect(container.read(themeModeProvider), ThemeMode.dark);
    expect(SettingsRepository(prefs).loadThemeMode(), ThemeMode.dark);
  });
}
