import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/bible/bible_repository.dart';
import '../../../data/bible/meta.dart';

final booksProvider = ChangeNotifierProvider(
  create: (_) => BooksProvider(
    BibleRepository(),
  ),
  lazy: false,
);

class BooksProvider with ChangeNotifier {
  final BibleRepository _repo;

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
