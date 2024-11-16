import 'dart:convert';

import 'package:bible/packages/usfm/src/lazy/lazy_chapter.dart';
import 'package:bible/packages/usfm/usfm.dart';

import '../../../../common/data/bible_state.dart';
import '../../../select_version/domain/bible_version.dart';
import 'package:flutter/services.dart';
import 'package:objectbox/objectbox.dart';

import '../domain/meta_book.dart';

// Local vs. remote data sources
class BibleRepository {
  final Box<BibleVersion> box;

  Bible? _version;

  BibleRepository({required this.box});

  BibleState getState() {
    return BibleState(
      versionId: 1,
    );
  }

  Future<Bible> getBible(int id) async {
    if (id == _version?.id) {
      return _version!;
    }

    final version = box.get(id);

    if (version == null) {
      throw '';
    }

    _version = await _getTranslation(version.abbreviation);

    return _version!;
  }

  Future<LazyBook> getBook(int versionId, String bookId) async {
    if (versionId != _version?.id) {
      await getBible(versionId);
    }

    final fileName = _version!.books.singleWhere((x) => x.id == bookId).file;

    final book = await rootBundle
        .loadString('assets/text/${_version!.abbreviation.toLowerCase()}/$fileName');

    return parseLazy(book);
  }

  Future<Bible> _getTranslation(String abbreviation) async {
    final c = await rootBundle
        .loadString('assets/text/${abbreviation.toLowerCase()}/meta.json');
    return Bible.fromJson(jsonDecode(c));
  }
}
