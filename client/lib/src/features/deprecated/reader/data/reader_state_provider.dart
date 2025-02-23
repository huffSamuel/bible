import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../packages/usfm/src/lazy/lazy_book.dart';
import '../../../../common/invariant/invariant.dart';
import '../../../bible/translations/data/bible_repository.dart';
import '../../../bible/translations/domain/meta_book.dart';
import 'bible_provider.dart';
import 'reader_state_repository.dart';

// TODO: Preserve scroll location for book/chapter

ChangeNotifierProvider<ReadingStateProvider> readingStateProvider(
  ReaderStateRepository repository,
  BibleRepository bibleRepository,
) =>
    ChangeNotifierProvider(
      create: (c) => ReadingStateProvider(
        c.read<BibleProvider>(),
      ),
    );

// We need to include scroll position in this
class ReadingStateProvider with ChangeNotifier {

  final BibleProvider _bibleProvider;
  int? get chapterIndex => _bibleProvider.chapterIndex!;
  int? get verseIndex => _bibleProvider.verseIndex;

  Bible get bible => _bibleProvider.bible;
  LazyBook? get book => _bibleProvider.book;
  double get scrollOffset => 200;

  ReadingStateProvider(
    this._bibleProvider,
  ) {
    _bibleProvider.addListener(_onBibleChanged);
  }

  void _onBibleChanged() {
    notifyListeners();
  }

  void setChapter(int index) {
    invariant(book != null);
    _bibleProvider.selectVerse(1);
    _bibleProvider.selectChapter(index);


    notifyListeners();
  }

  void setVerse(int index) {
    invariant(book != null);
    invariant(chapterIndex != null);

    _bibleProvider.selectVerse(index);

    notifyListeners();
  }

  void previousChapter() {
    invariant(chapterIndex != null);

    if (chapterIndex == 0) {
      return;
    }

    setChapter(chapterIndex! - 1);
  }

  void nextChapter() {
    invariant(book != null);
    invariant(chapterIndex != null);

    if (chapterIndex == book!.chapters.length) {
      return;
    }

    setChapter(chapterIndex! + 1);
  }
}
