import 'package:bible/data/bible/meta.dart';
import 'package:bible/presentation/bible/table_of_contents/books_provider.dart';
import 'package:flutter/material.dart';
import 'package:rxdart/rxdart.dart';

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
