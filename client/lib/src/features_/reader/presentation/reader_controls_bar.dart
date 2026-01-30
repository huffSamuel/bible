import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/providers/current_book.dart';
import '../data/providers/current_chapter.dart';
import 'reader_navigation_dialog.dart';

class ReaderControlsBar extends ConsumerWidget {
  final Duration duration;
  final VoidCallback onScrollToTop;

  const ReaderControlsBar({
    super.key,
    required this.duration,
    required this.onScrollToTop,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);

    final canNext = ref.watch(canNextChapterProvider);
    final canPrevious = ref.watch(canPreviousChapterProvider);
    final currentBook = ref.watch(currentBookProvider);

    final currentChapter = ref.read(currentChapterProvider.notifier);

    return Container(
      color: Theme.of(context).colorScheme.surface,
      // child: SeparatedBuilder(
      //   builder: (context, children) => Row(
      //     children: children,
      //   ),
      //   separatorBuilder: (_) => SizedBox(width: 8),
      //   children: [
      //     Expanded(
      //       child: TextButton(
      //         child: Text(
      //           currentBook?.name ?? '',
      //           style: theme.textTheme.bodyLarge!.copyWith(
      //             fontWeight: FontWeight.w600,
      //             fontSize: 18.0,
      //             color: Theme.of(context).colorScheme.onSurfaceVariant,
      //           ),
      //         ),
      //         onPressed: () => showReaderNavigationDialog(context),
      //       ),
      //     ),
      //     IconButton(
      //       icon: const Icon(
      //         Icons.chevron_left_rounded,
      //       ),
      //       onPressed: canPrevious ? currentChapter.previous : null,
      //     ),
      //     IconButton(
      //       icon: const Icon(
      //         Icons.chevron_right_rounded,
      //       ),
      //       onPressed: canNext ? currentChapter.next : null,
      //     ),
      //   ],
      // ),
    );
  }
}
