import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/common/providers/current_chapter.dart';

class PreviousChapterButton extends ConsumerWidget {
  const PreviousChapterButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final index = ref.watch(currentChapterIndexProvider);
    final currentChapter = ref.read(currentChapterIndexProvider.notifier);

    final onPressed = index.hasValue && index.value != null && index.value! > 0
        ? currentChapter.previous
        : null;

    return IconButton(
      onPressed: onPressed,
      icon: Icon(Icons.chevron_left_rounded),
    );
  }
}
