import 'package:bible/data/bible/bible_service.dart';
import 'package:bible/data/bible/meta.dart';
import 'package:bible/data/book_parser.dart';
import 'package:bible/data/lazy_book.dart';
import 'package:bible/data/lazy_chapter.dart';
import 'package:bible/data/usfm_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TranslationProvider with ChangeNotifier {
  final TranslationRepository _repo;

  MetaTranslation? _meta;

  MetaTranslation? get translation => _meta;

  TranslationProvider(this._repo) {
    getTranslation('');
  }

  void getTranslation(String abbr) {
    _repo.getTranslation().then((t) {
      _meta = t;
      notifyListeners();
    });
  }
}

class BookProvider with ChangeNotifier {
  final TranslationProvider? _provider;

  MetaBook? _meta;

  MetaBook? get book => _meta;

  BookProvider(this._provider) {
    if (_provider != null) {
      getBook('GEN');
    }
  }

  void getBook(String id) {
    if (_provider != null && _provider.translation != null) {
      final meta = _provider.translation!.books.singleWhere((x) => x.id == id);

      _meta = meta;
    }
  }
}

class ChapterProvider with ChangeNotifier {
  final BookProvider? _provider;

  int? _chapter;

  int? get chapter => _chapter;

  ChapterProvider(this._provider) {}

  void getChapter(int index) {
    if (_provider != null && _provider.book != null) {
      _chapter = _provider.book!.chapters[index];
    }
  }
}
