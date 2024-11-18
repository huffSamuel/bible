import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../../packages/usfm/usfm.dart';
import '../../../../common/common/bible_provider.dart';
import '../../../../common/data/optional.dart';
import '../../../../common/invariant/invariant.dart';
import '../../translations/data/translation_repository.dart';
import '../domain/reader_state.dart';
import 'reader_state_repository.dart';

// TODO: Preserve scroll location for book/chapter

ChangeNotifierProvider<ReadingStateProvider> readingStateProvider(
  ReaderStateRepository repository,
  BibleRepository bibleRepository,
) =>
    ChangeNotifierProvider(
      create: (c) => ReadingStateProvider(
        repository,
        bibleRepository,
        c.read<BibleProvider>(),
      ),
    );

// We need to include scroll position in this
class ReadingStateProvider with ChangeNotifier {
  final ReaderStateRepository _repository;
  final BibleRepository _bibleRepository;

  ReaderState _readerState = ReaderState();

  LazyBook? _book;

  final BibleProvider translationProvider;
  int get chapterIndex => _readerState.selectedChapterIndex ?? -1;
  String? get header => _book?.header;
  List<Chapter<LazyParagraph>>? get chapters => _book?.chapters;

  String get translation =>
      translationProvider.translation!.abbreviation.toLowerCase();

  ReadingStateProvider(
      this._repository, this._bibleRepository, this.translationProvider) {
    _readerState = _repository.get();

    if (_readerState.selectedVersion == null) {
      return;
    }

    _bibleRepository.getBible(_readerState.selectedVersion!).then((_) async {
      if (_readerState.selectedBookId == null) {
        return;
      }

      _book = await _bibleRepository.getBook(1, _readerState.selectedBookId!);
    });
    translationProvider.addListener(_onTranslationChanged);
  }

  void _onTranslationChanged() {
    if (translationProvider.translation == null) {
      return;
    }

    if (_book == null) {
      return;
    }

    final book = translationProvider.translation!.books
        .where((x) => x.id == _book!.id)
        .singleOrNull;

    if (book != null) {
      _readerState = _repository.set(_readerState.copyWith(
        selectedBookId: Optional.some(book.id),
        selectedVersion: Optional.some(translationProvider.translation!.id),
      ));

      rootBundle.loadString('assets/text/$translation/${book.file}').then((b) {
        _book = parseLazy(b);
        notifyListeners();
      });
    } else {
      // This needs to re-pop the select book dialog
    }
  }

  void setBook(String file) {
    rootBundle.loadString('assets/text/$translation/$file').then((b) {
      _book = parseLazy(b);
      _readerState = _repository.set(_readerState.copyWith(
        selectedChapterIndex: Optional.none(),
        selectedBookId: Optional.some(_book!.id),
      ));
    });
  }

  void setChapter(int index) {
    invariant(_book != null);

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

    if (_readerState.selectedChapterIndex == chapters!.length - 1) {
      return;
    }

    setChapter(_readerState.selectedChapterIndex! + 1);
  }
}
