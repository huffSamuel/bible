import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../packages/usfm/usfm.dart';
import '../../../../common/data/bible_state.dart';
import '../../../../common/data/optional.dart';
import '../../../../common/invariant/invariant.dart';
import '../../../../common/ioc.dart';
import '../../../bible/translations/data/bible_repository.dart';
import '../../../bible/translations/domain/meta_book.dart';

ChangeNotifierProvider<BibleProvider> get metaTranslationProvider =>
    ChangeNotifierProvider(
      create: (_) => BibleProvider(
        ioc(),
      ),
      lazy: false,
    );

class BibleProvider with ChangeNotifier {
  final BibleRepository _repo;

  late BibleState _state;

  BibleProvider(this._repo) {
    _restore();
    selectVersion(_state.versionId);
  }

  Future<void> _restore() async {
    _state = _repo.getState();
    _bible = await _repo.getTranslation(_state.versionId);

    if (_state.bookId != null) {
      _book = await _repo.getBook(_state.versionId, _state.bookId!);
    }

    notifyListeners();
  }

  late Bible _bible;
  Bible get bible => _bible;

  LazyBook? _book;
  LazyBook? get book => _book;

  int? get chapterIndex => _state.chapterIndex;
  int? get verseIndex => _state.verseIndex;

  Future<void> selectVersion(int id) async {
    if (id == _state.versionId) {
      return;
    }

    _state = _repo.setState(
      _state.copyWith(
        versionId: id,
      ),
    );

    _bible = await _repo.getTranslation(id);

    if (_state.bookId != null) {
      await selectBook(_state.bookId!);
    }

    notifyListeners();
  }

  Future<void> selectBook(String id) async {
    _state = _repo.setState(
      _state.copyWith(
        bookId: Optional.some(id),
        chapterIndex: Optional.some(0),
      ),
    );

    _book = await _repo.getBook(_state.versionId, _state.bookId!);

    notifyListeners();
  }

  void selectChapter(int index) {
    invariant(_book != null);
    invariant(index <= _book!.chapters.length);

    _state = _repo.setState(
      _state.copyWith(
        chapterIndex: Optional.some(index),
        verseIndex: Optional.some(1),
      ),
    );
  }

  void selectVerse(int index) {
    invariant(_book != null);

    _state = _repo.setState(
      _state.copyWith(
        verseIndex: Optional.some(index)
      ),
    );
  }
}
