import 'package:bible/src/features/reader/domain/bible.dart';

import '../commands/build_metadata.dart';
import 'domain/meta_book.dart';

class BibleBuilder {
  String? _abbreviation;
  String? _title;
  List<MetaBook> _books = [];

  void title(String title) => _title = title;
  void abbreviation(String ab) => _abbreviation = ab;
  void addBook(MetaBook book) => _books.add(book);

  void _reset() {
    _abbreviation = null;
    _title = null;
    _books.clear();
  }

  List<MetaBook> get books => _books;

  Bible build() {
    _books.sort((a, b) => a.order.compareTo(b.order));

    final b = Bible(
      abbreviation: _abbreviation!,
      title: _title!,
      books: List.from(_books.map((x) => x.toBook())),
      language: 'en',
    );

    _reset();

    return b;
  }
}
