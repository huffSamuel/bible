import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'current_book.dart';

part 'current_chapter.g.dart';

@Riverpod(keepAlive: true, dependencies: [CurrentBookIndex])
class CurrentChapterIndex extends _$CurrentChapterIndex {
  @override
  Future<int?> build() async {
    ref.listen(currentBookIndexProvider, (_, __) => _onBookChanged());
    // load from shared preference
    return null;
  }

  void _onBookChanged() {
    state = AsyncData(0);
  }

  void select(int index) {
    state = AsyncData(index);
  }

  void next() {
    select(state.value! + 1);
  }

  void previous() {
    select(state.value! - 1);
  }
}