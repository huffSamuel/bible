import 'package:bible/src/features/reader/data/providers/current_book.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'current_chapter.g.dart';

@Riverpod(keepAlive: true)
class CurrentChapter extends _$CurrentChapter {
  @override
  int? build() {
    return null;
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

  void select(int chapter) {
    state = chapter;
  }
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