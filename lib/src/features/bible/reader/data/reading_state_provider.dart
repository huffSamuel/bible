import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../../../packages/usfm/usfm.dart';
import '../../../../common/common/meta_translation_provider.dart';

final readingStateProvider = ChangeNotifierProvider(
    create: (c) => ReadingStateProvider(c.read<MetaTranslationProvider>()));

// We need to include scroll position in this
class ReadingStateProvider with ChangeNotifier {
  int _chapterIndex = -1;
  LazyBook? _book;

  final MetaTranslationProvider translationProvider;
  int get chapterIndex => _chapterIndex;
  String? get header => _book?.header;
  List<Chapter<LazyParagraph>>? get chapters => _book?.chapters;

  String get translation => translationProvider.translation!.abbreviation.toLowerCase();

  ReadingStateProvider(this.translationProvider) {
    translationProvider.addListener(_onTranslationChanged);
  }

  void _onTranslationChanged() {
    if (translationProvider.translation == null) {
      return;
    }

    if (_book == null) {
      return;
    }

    final book =
        translationProvider.translation!.books.where((x) => x.id == _book!.id).singleOrNull;

    if (book != null) {
      rootBundle.loadString('assets/text/$translation/${book.file}').then((b) {
        _book = parseLazy(b);
        notifyListeners();
      });
    } else {
      // This needs to re-pop the select book dialog
    }

    // TODO: This needs a full reading state to indicate we're loading the file.
    // Required for downloading, not so much for parsing.
  }

  void setBook(String file) {
    rootBundle.loadString('assets/text/$translation/$file').then((b) {
      _book = parseLazy(b);
      _chapterIndex = -1;
    });
  }

  void setChapter(int index) {
    _chapterIndex = index;
    notifyListeners();
  }

  void previousChapter() {
    if (_chapterIndex == 0) {
      return;
    }

    setChapter(_chapterIndex - 1);
  }

  void nextChapter() {
    if (_chapterIndex == chapters!.length - 1) {
      return;
    }

    setChapter(_chapterIndex + 1);
  }
}
