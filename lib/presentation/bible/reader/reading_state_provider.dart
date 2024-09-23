import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../package/usfm/usfm.dart';

SingleChildWidget get readingStateProvider =>
    ChangeNotifierProvider(create: (_) => ReadingStateProvider());

class ReadingStateProvider with ChangeNotifier {
  Chapter<LazyParagraph>? _chapter;
  LazyBook? _book;

  Chapter<LazyParagraph>? get chapter => _chapter;
  String? get header => _book?.header;

  ReadingStateProvider() {
    setBook('02-GENeng-kjv2006.usfm');
  }

  void setBook(String file) {
    rootBundle.loadString('assets/eng/' + file).then((b) {
      _book = parseLazy(b);
      setChapter(0);
    });
  }

  void setChapter(int index) {
    _chapter = _book!.chapters[index];
    notifyListeners();
  }
}
