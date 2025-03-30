import 'package:bible/src/common/ioc.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/book.dart';
import 'current_book.dart';

part 'current_chapter.g.dart';

@Riverpod(keepAlive: true, dependencies: [CurrentBook])
class CurrentChapter extends _$CurrentChapter {
  final _sharedPreferences = ioc<SharedPreferences>();

  @override
  int? build() {
    ref.listen(
      currentBookProvider,
      (a, b) => _onBookChange(a, b),
      fireImmediately: true,
    );

    return _sharedPreferences.getInt('current_chapter');
  }

  // TODO: This is breaking 
  void _onBookChange(Book? oldBook, Book? newBook) {
    bool isResettingChange = (newBook == null && oldBook != null) || (oldBook != null && newBook?.name != oldBook.name);

    if (isResettingChange) {
      _select(null);
    }

    
  }

  void next() {
    if (state == null) {
      return;
    }

    _select(state! + 1);
  }

  void previous() {
    if (state == null) {
      return;
    }

    _select(state! - 1);
  }

  Future<void> _select(int? chapter) async {
    if (chapter == null) {
      await _sharedPreferences.remove('current_chapter');
    } else {
      await _sharedPreferences.setInt('current_chapter', chapter);
    }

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
