import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart';
import '../domain/meta_book.dart';

final bibleProvider = Provider<Bible>((ref) => kjv);
final bookProvider = Provider<MetaBook?>((ref) => null);
final chapterProvider = Provider<int>((ref) => 1);

final textStateProvider =
    NotifierProvider<TextStateNotifier, TextState>(TextStateNotifier.new);

class TextState {
  final Bible? bible;
  final MetaBook? book;
  final int? chapter;

  TextState({this.bible, this.book, this.chapter});
}

class TextStateNotifier extends Notifier<TextState> {
  @override
  TextState build() {
    return TextState(
      bible: kjv,
      book: MetaBook(
        id: 'GEN',
        title: 'Genesis',
        chapters: [],
      ),
      chapter: 1,
    );
  }

  void setTranslation(Bible bible) {
    state = TextState(
      bible: bible,
      book: bible.books![0],
      chapter: 1,
    );
  }
}

final bibleTextProvider = FutureProvider<String>((ref) {
  print('bible text');
  final repository = BibleTextRepository();

  final state = ref.watch(textStateProvider);


  if (state.bible == null || state.book == null || state.chapter == null) {
    print('something is null');
    return '';
  }

  print('text');
  return repository.get(state.bible!, state.book!, state.chapter!);
});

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

  Future<String> get(Bible bible, MetaBook book, int chapterIndex) async {
    final text = await rootBundle.loadString('assets/text/kjv/02-GENeng-kjv2006.usfm');

    return text;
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
