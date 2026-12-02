import 'package:material_ui/material_ui.dart';

import '../../core/widgets/placeholder_view.dart';

class MyListScreen extends StatelessWidget {
  const MyListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My List')),
      body: const PlaceholderView(
        icon: Icons.bookmark_border,
        text: 'Your saved movies will appear here',
      ),
    );
  }
}
