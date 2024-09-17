import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import 'book_provider.dart';

SingleChildWidget get chapterProvider =>
    ChangeNotifierProxyProvider<BookProvider, ChapterProvider>(
      create: (_) => ChapterProvider(null),
      update: (_, book, __) => ChapterProvider(book),
    );

class ChapterProvider with ChangeNotifier {
  final BookProvider? _provider;

  int? _chapter = 1;

  int? get chapter => _chapter;

  ChapterProvider(this._provider) {
    if (_provider != null) {
      getChapter(1);
    }
  }

  void getChapter(int index) {
    if (_provider != null && _provider.book != null) {
      _chapter = _provider.book!.chapters[index];

      notifyListeners();
    }
  }
}
