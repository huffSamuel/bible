import 'package:bible/src/features/reader/domain/book.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'current_book.g.dart';

@Riverpod(keepAlive: true)
class CurrentBook extends _$CurrentBook {
  @override
  Book? build() {
    return null;
  }

  void set(Book book) {
    state = book;
  }
}


