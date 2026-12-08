import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../data/models/movie.dart';
import '../my_list/my_list_notifier.dart';

/// "Add to My List" button. Colour, width and icon animate
/// when the saved state changes.
class WatchlistButton extends ConsumerWidget {
  const WatchlistButton({super.key, required this.movie});

  final Movie movie;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final saved = ref.watch(isSavedProvider(movie.id)).value ?? false;
    final colors = Theme.of(context).colorScheme;
    final foreground = saved ? colors.onPrimary : colors.onSurface;

    return Semantics(
      button: true,
      toggled: saved,
      label: saved ? 'Remove from My List' : 'Add to My List',
      excludeSemantics: true,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        decoration: BoxDecoration(
          color: saved ? colors.primary : colors.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Material(
          type: MaterialType.transparency,
          child: InkWell(
            borderRadius: BorderRadius.circular(24),
            onTap: () =>
                ref.read(isSavedProvider(movie.id).notifier).toggle(movie),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    transitionBuilder: (child, animation) =>
                        ScaleTransition(scale: animation, child: child),
                    child: Icon(
                      saved ? Icons.check : Icons.add,
                      key: ValueKey(saved),
                      color: foreground,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    saved ? 'In My List' : 'Add to My List',
                    style: Theme.of(context)
                        .textTheme
                        .labelLarge
                        ?.copyWith(color: foreground),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
