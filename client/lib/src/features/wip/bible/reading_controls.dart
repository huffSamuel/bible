import 'package:bible/src/common/common/shared/separated_row.dart';
import 'package:bible/src/features/wip/select_book_chapter/presentation/select_book_chapter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ReadingControlsView extends ConsumerWidget {
  final Duration duration;
  final VoidCallback onScrollToTop;

  const ReadingControlsView({
    super.key,
    required this.duration,
    required this.onScrollToTop,
  });

  String _location() {
    return 'BOOK';
  }

  VoidCallback? _next() {
    return null;
  }

  VoidCallback? _previous() {
    return null;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    return SeparatedBuilder(
      builder: (context, children) => Row(
        children: children,
      ),
      separatorBuilder: (_) => SizedBox(width: 8),
      children: [
        Expanded(
          child: TextButton(
            child: Text(
              _location(),
              style: theme.textTheme.bodyLarge!.copyWith(
                fontWeight: FontWeight.w600,
                fontSize: 18.0,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
            onPressed: () => showTableOfContents(context),
          ),
        ),
        IconButton(
          icon: const Icon(
            Icons.chevron_left_rounded,
          ),
          onPressed: _previous(),
        ),
        IconButton(
          icon: const Icon(
            Icons.chevron_right_rounded,
          ),
          onPressed: _next(),
        ),
      ],
    );
  }
}
