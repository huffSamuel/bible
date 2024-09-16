import 'package:flutter/widgets.dart';

import 'book_provider.dart';

class ChapterProvider with ChangeNotifier {
  final BookProvider? _provider;

  int? _chapter;

  int? get chapter => _chapter;

  ChapterProvider(this._provider);

  void getChapter(int index) {
    if (_provider != null && _provider.book != null) {
      _chapter = _provider.book!.chapters[index];
    }
  }
}
