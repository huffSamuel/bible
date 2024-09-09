import 'dart:convert';

import 'meta.dart';
import '../book_parser.dart';
import '../lazy_book.dart';
import '../usfm_parser.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class TranslationRepository {
  MetaTranslation? _translation;

  Future<MetaTranslation> getTranslation() async =>
      _translation ??= await _getTranslation();

  Future<MetaTranslation> _getTranslation() async {
    final c = await rootBundle.loadString('assets/eng/meta.json');
    return MetaTranslation.fromJson(jsonDecode(c));
  }
}

class BibleProvider with ChangeNotifier {
  final TranslationRepository service;

  BibleState? _state;

  BibleState? get state => _state;

  BibleProvider({required this.service});

  void getChapter(int index) {
    
  }

  void getBook(String id) async {
    final t = await service.getTranslation();
    final b = t.books.where((x) => x.id == id).single;

    final c = await rootBundle.loadString('assets/eng/${b.file}');

    final book = BookParser().parse(c);

    _state = BibleState(
      book: book,
      chapter: book.chapters[0].evaluate(),
    );

    notifyListeners();
  }
}

class BibleState {
  final LazyBook book;
  final Chapter chapter;

  BibleState({required this.book, required this.chapter});
}
