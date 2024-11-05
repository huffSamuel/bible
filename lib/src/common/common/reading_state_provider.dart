import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../packages/usfm/usfm.dart';

final readingStateProvider =
    ChangeNotifierProvider(create: (_) => ReadingStateProvider());

class ReadingStateProvider with ChangeNotifier {
  int _chapterIndex = -1;
  LazyBook? _book;

  final translation = 'kjv';
  int get chapterIndex => _chapterIndex;
  String? get header => _book?.header;
  List<Chapter<LazyParagraph>>? get chapters => _book?.chapters;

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
