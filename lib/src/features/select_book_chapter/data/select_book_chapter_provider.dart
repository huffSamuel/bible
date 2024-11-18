import 'package:bible/src/features/select_book_chapter/data/select_book_chapter_repository.dart';
import 'package:provider/provider.dart';

import '../../../common/data/optional.dart';
import '../../../common/invariant/invariant.dart';
import '../../bible/reader/data/bible_provider.dart';
import '../../bible/reader/data/reader_state_provider.dart';
import '../../bible/translations/domain/meta_book.dart';
import '../domain/select_book_state.dart';

Provider<SelectBookChapterProvider> selectBookChapterProvider(SelectBookChapterRepository repo) => Provider(
  create: (c) => SelectBookChapterProvider(
    provider: c.read(),
    bibleProvider: c.read(),
    repository: repo,
  ),
);

class SelectBookChapterProvider {
  final ReadingStateProvider provider;
  final BibleProvider bibleProvider;
  final SelectBookChapterRepository repository;

  late SelectBookState _state;

  String? get selectedBookId => bibleProvider.book?.id;

  SelectBookChapterProvider({
    required this.provider,
    required this.bibleProvider,
    required this.repository,
  }) {
    _state = repository.getState();
  }

  String? get initiallyExpandedBookId => bibleProvider.book?.id;
  double get scrollOffset => _state.scrollOffset;

  void selectBook(MetaBook book) {
    bibleProvider.selectBook(book.id);
  }

  void selectChapter(int index) {
    provider.setChapter(index);
  }

  void setScrollOffset(double scrollOffset) {
    _state = repository.setState(_state.copyWith(scrollOffset: scrollOffset));
  }
}
