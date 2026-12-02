import 'package:material_ui/material_ui.dart';

import '../../core/widgets/placeholder_view.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: const PlaceholderView(
        icon: Icons.search,
        text: 'Search is coming soon',
      ),
    );
  }
}
