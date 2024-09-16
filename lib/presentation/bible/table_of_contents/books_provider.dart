import 'package:flutter/material.dart';

import '../../../data/bible/bible_service.dart';
import '../../../data/bible/meta.dart';

class BooksProvider with ChangeNotifier {
  final TranslationRepository _repo;

  List<MetaBook>? _books;

  List<MetaBook>? get books => _books;

  BooksProvider(this._repo) {
    getTranslation('');
  }

  void getTranslation(String abbr) {
    _repo.getTranslation().then((t) {
      _books = t.books;
      notifyListeners();
    });
  }
}
