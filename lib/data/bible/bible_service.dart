import 'package:flutter/material.dart';

import '../../package/usfm/usfm.dart';
import 'bible_repository.dart';

class BibleProvider with ChangeNotifier {
  final BibleRepository service;

  BibleState? _state;

  BibleState? get state => _state;

  BibleProvider({required this.service});

  void getChapter(int index) {}

  void selectBook(String id) {
    service.getBook(id).then((b) {
      _state = BibleState(
        book: b,
        chapter: b.chapters[0],
      );
      notifyListeners();
    });
  }
}

class BibleState {
  final LazyBook book;
  final Chapter chapter;

  BibleState({
    required this.book,
    required this.chapter,
  });
}
