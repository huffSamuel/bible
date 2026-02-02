import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../logic/can_next_chapter.dart';
import '../../../../core/common/providers/current_chapter.dart';

class NextChapterButton extends ConsumerWidget {
  const NextChapterButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canNext = ref.watch(canNextChapterProvider);
    final currentChapter = ref.read(currentChapterIndexProvider.notifier);

    return IconButton(
      onPressed: canNext ? currentChapter.next : null,
      icon: Icon(Icons.chevron_right_rounded),
    );
  }
}
