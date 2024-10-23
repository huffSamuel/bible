import 'dart:convert';

import 'package:flutter/services.dart';

import '../../../common/invariant/invariant.dart';
import '../../../../packages/usfm/src/lazy/lazy_book.dart';
import '../domain/meta_translation.dart';

class BibleRepository {
  MetaTranslation? _translation;

  Future<MetaTranslation> getTranslation() async =>
      _translation ??= await _getTranslation();

  Future<MetaTranslation> _getTranslation() async {
    final c = await rootBundle.loadString('assets/kjv/meta.json');
    return MetaTranslation.fromJson(jsonDecode(c));
  }

  Future<LazyBook> getBook(String id) async {
    invariant(_translation != null);

    final meta = _translation!.books.where((x) => x.id == id).single;

    final contents = await rootBundle.loadString('assets/kjv/${meta.file}');

    return parseLazy(contents);
  }
}
