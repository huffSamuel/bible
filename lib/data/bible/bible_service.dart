import 'package:flutter/material.dart';

import '../../package/usfm/usfm.dart';
import 'bible_repository.dart';

class BibleService with ChangeNotifier {
  final BibleRepository repository;

  BibleState? _state;

  BibleState? get state => _state;

  BibleService({required this.repository});

  void getChapter(int index) {}

  void selectBook(String id) {
    repository.getBook(id).then((b) {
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
