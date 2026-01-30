import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../common/ioc.dart';
import '../../../core/data/bible.dart';
import '../../../core/data/book.dart';
import 'current_bible.dart';

part 'current_book.g.dart';

@Riverpod(keepAlive: true, dependencies: [CurrentBible])
class CurrentBook extends _$CurrentBook {
  final _sharedPreferences = ioc<SharedPreferences>();

  @override
  Book? build() {
    ref.listen(
      currentBibleProvider,
      (a, b) => _onBibleChanged(b),
      fireImmediately: true,
    );

    return null;
  }

  Book? _bookFromBible(Bible? bible) {
    final bookName = _sharedPreferences.getString('current_book_name');

    if (bookName == null && state == null || bible == null) {
      return null;
    }

    return bible.books.where((x) => x.name == bookName).singleOrNull;
  }

  void _onBibleChanged(Bible? b) {
    if (b == null) {
      return;
    }

    _set(_bookFromBible(b));
  }

  Future<void> set(Book book) => _set(book);

  Future<void> _set(Book? book) async {
    if (book == null) {
      await _sharedPreferences.remove('current_book_name');
    } else {
      await _sharedPreferences.setString('current_book_name', book.name);
    }

    state = book;
  }
}
