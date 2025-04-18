import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../reader/data/providers/current_bible.dart';
import '../../reader/data/providers/current_book.dart';
import '../../reader/data/providers/current_chapter.dart';
import '../../reader/data/providers/reader_text.dart';

class EagerInitialization extends ConsumerWidget {
  const EagerInitialization({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentBible = ref.watch(currentBibleProvider);
    final currentBook = ref.watch(currentBookProvider);
    final currentChapter = ref.watch(currentChapterProvider);
    final text = ref.watch(readerTextProvider);
    return child;
  }
}
