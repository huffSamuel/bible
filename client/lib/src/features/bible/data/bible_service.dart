import 'dart:io';

import 'package:path/path.dart';

import '../domain/meta_book.dart';

class BibleRepository {
  Future<List<Bible>> translations() {
    // GET /translations
    return Future.value([
      kjv.copyWith(books: []),
      asv.copyWith(books: []),
    ]);
  }

  Future<Bible> translation(int id) {
    // GET /translations/{id}
    return Future.value(id == 1 ? kjv : asv);
  }
}

class BibleTextRepository {
  File _handle(Bible bible, MetaBook book, int chapterIndex) {
    final fileName = '${book.id}_$chapterIndex.usfm';

    return File(join('files', 'en', bible.abbreviation, fileName));
  }

  Future<bool> has(Bible bible, MetaBook book, int chapterIndex) {
    return _handle(bible, book, chapterIndex).exists();
  }

  Future<String> get(Bible bible, MetaBook book, int chapterIndex) {
    return _handle(bible, book, chapterIndex).readAsString();
  }
}

const kjv = Bible(
  id: 1,
  name: 'King James Version',
  abbreviation: 'KJV',
);
const asv = Bible(
  id: 2,
  name: 'American Standard Version',
  abbreviation: 'ASV',
);
