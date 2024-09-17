import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../data/bible/meta.dart';
import 'books_provider.dart';

SingleChildWidget get bookProvider =>
    ChangeNotifierProxyProvider<BooksProvider, BookProvider>(
      create: (_) => BookProvider(null),
      update: (_, translation, __) => BookProvider(translation),
    );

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

      notifyListeners();
    }
  }
}
