import 'package:provider/provider.dart';

import '../../../common/data/optional.dart';
import '../../../common/invariant/invariant.dart';
import '../../bible/reader/data/reader_state_provider.dart';
import '../../bible/translations/domain/meta_book.dart';
import '../domain/select_book_state.dart';

final selectBookChapterProvider = Provider(
  create: (c) => SelectBookChapterProvider(provider: c.read()),
);

class SelectBookChapterProvider {
  final ReadingStateProvider provider;

  SelectBookState _state = SelectBookState();

  MetaBook? _selectedBook;

  String? get selectedBookId => _selectedBook?.id;
  int? selectedChapter;

  SelectBookChapterProvider({required this.provider}) 
  {
    provider.addListener(() {

    });
  }

  String? get initiallyExpandedBookId => _state.selectedBookId;
  double get scrollOffset => _state.scrollOffset;

  void selectBook(MetaBook book) {
    _state = _state.copyWith(
      selectedBookId: Optional.none(),
    );
    _selectedBook = book;
    provider.setBook(book.file);
  }

  void selectChapter(int index) {
    invariant(_selectedBook != null);

    selectedChapter = index;
    provider.setChapter(index);
    _state = _state.copyWith(
      selectedBookId: Optional.some(_selectedBook!.id),
    );
  }

  void setScrollOffset(double scrollOffset) {
    _state = _state.copyWith(scrollOffset: scrollOffset);
  }
}
