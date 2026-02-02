import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/common/providers/current_bible.dart';
import '../../../core/common/providers/current_book.dart';
import '../../../core/common/providers/current_chapter.dart';

part 'can_next_chapter.g.dart';

@Riverpod(keepAlive: true, dependencies: [CurrentChapterIndex, currentBook, CurrentBible])
bool canNextChapter(Ref ref) {
  final current = ref.watch(currentChapterIndexProvider);
  final book = ref.watch(currentBookProvider);
  final bible = ref.watch(currentBibleProvider);

  if (bible == null || !current.hasValue || current.value == null || book == null) {
    return false;
  }

  return book.chapters.length > current.value!;
}
