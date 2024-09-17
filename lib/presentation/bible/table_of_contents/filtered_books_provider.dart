import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:rxdart/rxdart.dart';

import '../../../data/bible/meta.dart';
import 'books_provider.dart';

SingleChildWidget get filteredBooksProvider =>
    ChangeNotifierProxyProvider<BooksProvider, FilteredBooksProvider>(
      create: (c) => FilteredBooksProvider(provider: null),
      update: (c, b, p) => FilteredBooksProvider(provider: b),
    );

class FilteredBooksProvider with ChangeNotifier {
  final _filter = BehaviorSubject.seeded('');
  final BooksProvider? provider;

  List<MetaBook>? _books;

  List<MetaBook> get books => _books ?? [];

  void _update(String? filter) {
    if (provider == null) {
      _books = [];
    } else if (filter == null) {
      _books = provider!.books;
    } else {
      _books = (provider!.books ?? [])
          .where((x) => x.title.toLowerCase().contains(filter.toLowerCase()))
          .toList();
    }

    notifyListeners();
  }

  FilteredBooksProvider({this.provider}) {
    _filter.distinct().listen(_update);
  }

  void setFilter(String? value) => _filter.add(value ?? '');
}
