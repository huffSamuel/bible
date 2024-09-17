import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../data/bible/bible_service.dart';
import '../../../data/bible/meta.dart';

SingleChildWidget get booksProvider => ChangeNotifierProvider(
      create: (_) => BooksProvider(
        TranslationRepository(),
      ),
      lazy: false,
    );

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
