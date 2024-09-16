import 'package:flutter/material.dart';

import '../../../data/bible/meta.dart';
import 'books_provider.dart';

class BookProvider with ChangeNotifier {
  final BooksProvider? _provider;

  MetaBook? _meta;

  MetaBook? get book => _meta;

  BookProvider(this._provider) {
    if (_provider != null) {
      selectBook('GEN');
    }
  }

  void selectBook(String id) {
    if (_provider != null && _provider.books != null) {
      final meta = _provider.books!.singleWhere((x) => x.id == id);

      _meta = meta;
    }
  }
}
