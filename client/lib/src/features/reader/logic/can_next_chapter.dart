import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'current_bible.dart';
import 'current_book.dart';
import 'current_chapter.dart';

part 'can_next_chapter.g.dart';

@Riverpod(keepAlive: true, dependencies: [CurrentChapterIndex, currentBook, CurrentBible])
bool canNextChapter(Ref ref) {
  final current = ref.watch(currentChapterIndexProvider);
  final book = ref.watch(currentBookProvider);
  final bible = ref.watch(currentBibleProvider);

  if (bible == null || !current.hasValue || book == null) {
    return false;
  }

  return book.chapters.length > current.value!;
}
