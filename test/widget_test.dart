import 'package:cinebox/app.dart';
import 'package:cinebox/di/providers.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpApp(WidgetTester tester) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
      child: const CineBoxApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows the four bottom navigation tabs', (tester) async {
    await _pumpApp(tester);

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Search'), findsWidgets);
    expect(find.text('My List'), findsWidgets);
    expect(find.text('Settings'), findsWidgets);
  });

  testWidgets('Settings tab shows the theme switch', (tester) async {
    await _pumpApp(tester);

    await tester.tap(find.byIcon(Icons.settings_outlined));
    await tester.pumpAndSettle();

    expect(find.byType(SegmentedButton<ThemeMode>), findsOneWidget);
    expect(find.text('Dark'), findsOneWidget);
  });
}
