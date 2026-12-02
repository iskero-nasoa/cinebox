import 'package:material_ui/material_ui.dart';

import '../../core/widgets/placeholder_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('CineBox')),
      body: const PlaceholderView(
        icon: Icons.movie_outlined,
        text: 'Trending movies are coming soon',
      ),
    );
  }
}
