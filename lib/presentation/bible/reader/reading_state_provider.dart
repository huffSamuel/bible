import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../data/book_parser.dart';
import '../../../data/lazy_book.dart';
import '../../../data/usfm_parser.dart';

SingleChildWidget get readingStateProvider =>
    ChangeNotifierProvider(create: (_) => ReadingStateProvider());

class ReadingStateProvider with ChangeNotifier {
  Chapter? _chapter;
  LazyBook? _book;

  Chapter? get chapter => _chapter;
  String? get header => _book?.header;

  ReadingStateProvider() {
    setBook('02-GENeng-kjv2006.usfm');
  }

  void setBook(String file) {
    rootBundle.loadString('assets/eng/' + file).then((b) {
      _book = BookParser().parse(b);
      setChapter(0);
    });
  }

  void setChapter(int index) {
    _chapter = _book!.chapters[index].evaluate();
    notifyListeners();
  }
}
