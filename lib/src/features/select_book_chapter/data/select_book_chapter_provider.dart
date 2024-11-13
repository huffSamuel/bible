import 'package:bible/src/features/bible/reader/data/reading_state_provider.dart';
import 'package:bible/src/features/bible/translations/domain/meta_book.dart';
import 'package:provider/provider.dart';

final selectBookChapterProvider = Provider(
  create: (c) => SelectBookChapterProvider(provider: c.read()),
);

class SelectBookChapterProvider {
  final ReadingStateProvider provider;

  double _scrollOffset = 0.0;
  String? _initiallyExpandedBookId;
  MetaBook? _selectedBook;

  String? get selectedBookId => _selectedBook?.id;
  int? selectedChapter;

  SelectBookChapterProvider({required this.provider});

  String? get initiallyExpandedBookId => _initiallyExpandedBookId;
  double get scrollOffset => _scrollOffset;

  void selectBook(MetaBook book) {
    _selectedBook = book;
    provider.setBook(book.file);
  }

  void selectChapter(int index) {
    selectedChapter = index;
    provider.setChapter(index);
    _initiallyExpandedBookId = _selectedBook?.id;
  }

  void setScrollOffset(double scrollOffset) {
    _scrollOffset = scrollOffset;
  }
}
