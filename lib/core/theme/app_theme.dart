import 'package:material_ui/material_ui.dart';

/// Material 3 theme built from a single seed colour.
/// Widgets must read colours from `Theme.of(context).colorScheme`,
/// never hardcode them.
abstract final class AppTheme {
  static const Color _seed = Color(0xFFE50914); // cinema red

  static ThemeData light() => _build(Brightness.light);

  static ThemeData dark() => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _seed,
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
      ),
      navigationBarTheme: NavigationBarThemeData(
        indicatorColor: colorScheme.primaryContainer,
      ),
    );
  }
}
