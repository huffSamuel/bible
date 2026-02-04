import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../entities/bible.dart';
import '../entities/book.dart';
import 'current_bible.dart';

part 'current_book.g.dart';

@Riverpod(keepAlive: true, dependencies: [CurrentBible])
class CurrentBookIndex extends _$CurrentBookIndex {
  @override
  Future<int?> build() async {
    ref.listen(
      currentBibleProvider,
      (a, b) => _onBibleChanged(a, b),
      fireImmediately: true,
    );

    return null;
  }

  void select(int index) {
    state = AsyncData(index);
  }

  void _onBibleChanged(Bible? current, Bible? next) {
    if (next == current || current == null || !state.hasValue) {
      return;
    }

    final ca = current.books[state.value!].abbreviation;
    final ni = next!.books.indexWhere((b) => b.abbreviation == ca);

    if (ni == state.value!) {
      return;
    }

    if (ni == -1) {
      state = AsyncData(null);
    } else {
      state = AsyncData(ni);
    }
  }
}

@Riverpod(keepAlive: true, dependencies: [CurrentBookIndex])
Book? currentBook(Ref ref) {
  final bible = ref.watch(currentBibleProvider);
  final currentBookIndex = ref.watch(currentBookIndexProvider);

  if (bible == null || !currentBookIndex.hasValue || currentBookIndex.value == null) {
    return null;
  }

  final book = bible.books[currentBookIndex.value!];

  return book;
}
