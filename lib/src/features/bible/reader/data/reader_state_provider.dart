import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../packages/usfm/src/lazy/lazy_book.dart';
import '../../../../common/data/optional.dart';
import '../../../../common/invariant/invariant.dart';
import '../../translations/data/bible_repository.dart';
import '../../translations/domain/meta_book.dart';
import '../domain/reader_state.dart';
import 'bible_provider.dart';
import 'reader_state_repository.dart';

// TODO: Preserve scroll location for book/chapter

ChangeNotifierProvider<ReadingStateProvider> readingStateProvider(
  ReaderStateRepository repository,
  BibleRepository bibleRepository,
) =>
    ChangeNotifierProvider(
      create: (c) => ReadingStateProvider(
        repository,
        c.read<BibleProvider>(),
      ),
    );

// We need to include scroll position in this
class ReadingStateProvider with ChangeNotifier {
  final ReaderStateRepository _repository;

  ReaderState _readerState = ReaderState();

  final BibleProvider _bibleProvider;
  int get chapterIndex => _readerState.selectedChapterIndex ?? -1;

  Bible get bible => _bibleProvider.bible;
  LazyBook? get book => _bibleProvider.book;

  ReadingStateProvider(
    this._repository,
    this._bibleProvider,
  ) {
    _readerState = _repository.get();

    _bibleProvider.addListener(_onTranslationChanged);
  }

  void _onTranslationChanged() {
    notifyListeners();
    // if (translationProvider.translation == null) {
    //   return;
    // }

    // if (_book == null) {
    //   return;
    // }

    // final book = translationProvider.translation!.books
    //     .where((x) => x.id == _book!.id)
    //     .singleOrNull;

    // if (book != null) {
    //   _readerState = _repository.set(_readerState.copyWith(
    //     selectedBookId: Optional.some(book.id),
    //     selectedVersion: Optional.some(translationProvider.translation!.id),
    //   ));

    //   rootBundle.loadString('assets/text/$translation/${book.file}').then((b) {
    //     _book = parseLazy(b);
    //     notifyListeners();
    //   });
    // } else {
    //   // This needs to re-pop the select book dialog
    // }
  }

  void setChapter(int index) {
    _readerState = _repository.set(_readerState.copyWith(
      selectedChapterIndex: Optional.some(index),
    ));
    notifyListeners();
  }

  void previousChapter() {
    invariant(_readerState.selectedChapterIndex != null);

    if (_readerState.selectedChapterIndex == 0) {
      return;
    }

    setChapter(_readerState.selectedChapterIndex! - 1);
  }

  void nextChapter() {
    invariant(_readerState.selectedChapterIndex != null);
    invariant(book != null);

    if (_readerState.selectedChapterIndex == book!.chapters.length) {
      return;
    }

    setChapter(_readerState.selectedChapterIndex! + 1);
  }
}
