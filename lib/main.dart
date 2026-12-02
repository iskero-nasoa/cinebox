import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'di/providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final prefs = await SharedPreferences.getInstance();

  runApp(
    ProviderScope(
      overrides: [
        // SharedPreferences is async to create, so we build it once here
        // and inject it into the Riverpod DI graph.
        sharedPreferencesProvider.overrideWithValue(prefs),
      ],
      child: const CineBoxApp(),
    ),
  );
}
