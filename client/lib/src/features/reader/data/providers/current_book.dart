import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/bible.dart';
import '../../domain/book.dart';
import 'current_bible.dart';

part 'current_book.g.dart';

@Riverpod(keepAlive: true, dependencies: [CurrentBible])
class CurrentBook extends _$CurrentBook {
  @override
  Book? build() {
    ref.listen(currentBibleProvider, (a, b) => _onBibleChanged(b));

    return null;
  }

  void _onBibleChanged(Bible b) {
    if (state == null) {
      return;
    }

    var book = b.books.where((x) => x.name == state!.name);

    set(book.isEmpty ? null : book.single);
  }

  void set(Book? book) {
    state = book;
  }
}
