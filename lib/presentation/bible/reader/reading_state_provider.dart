import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../data/bible/meta.dart';
import '../../../data/book_parser.dart';
import '../../../data/lazy_book.dart';
import '../../../data/usfm_parser.dart';

class ReadingStateProvider with ChangeNotifier {
  Chapter? _chapter;
  LazyBook? _book;

  Chapter? get chapter => _chapter;
  String? get header => _book?.header;

  void setBook(MetaBook book) {
    rootBundle.loadString('assets/eng/' + book.file).then((b) {
      _book = BookParser().parse(b);
    });
  }

  void setChapter(int index) {
    _chapter = _book!.chapters[index].evaluate();
    notifyListeners();
  }
}
