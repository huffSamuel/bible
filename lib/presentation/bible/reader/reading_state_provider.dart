import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../package/usfm/usfm.dart';

SingleChildWidget get readingStateProvider =>
    ChangeNotifierProvider(create: (_) => ReadingStateProvider());

class ReadingStateProvider with ChangeNotifier {
  int _chapterIndex = 0;
  LazyBook? _book;

  int get chapterIndex => _chapterIndex;
  String? get header => _book?.header;
  List<Chapter<LazyParagraph>>? get chapters => _book?.chapters;

  ReadingStateProvider() {
    setBook('02-GENeng-kjv2006.usfm');
  }

  void setBook(String file) {
    rootBundle.loadString('assets/kjv/' + file).then((b) {
      _book = parseLazy(b);
      setChapter(0);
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
