import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/book.dart';
import 'current_book.dart';

part 'current_chapter.g.dart';

@Riverpod(keepAlive: true)
class CurrentChapter extends _$CurrentChapter {
  @override
  int? build() {
    ref.listen(currentBookProvider, (a, b) => _onBookChange(a, b));

    return null;
  }

  void _onBookChange(Book? oldBook, Book? newBook) {
    if (newBook == null || newBook.name != oldBook?.name) {
      _select(null);
    }
  }

  void next() {
    if (state == null) {
      return;
    }

    state = state! + 1;
  }

  void previous() {
    if (state == null) {
      return;
    }

    state = state! - 1;
  }

  void _select(int? chapter) {
    state = chapter;
  }

  void select(int chapter) => _select(chapter);
}

@riverpod
bool canPreviousChapter(Ref ref) {
  final current = ref.watch(currentChapterProvider);

  return current != null && current > 1;
}

@riverpod
bool canNextChapter(Ref ref) {
  final current = ref.watch(currentChapterProvider);
  final book = ref.watch(currentBookProvider);

  if (current == null || book == null) {
    return false;
  }

  return current < book.chapters.length;
}
