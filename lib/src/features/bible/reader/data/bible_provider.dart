import 'package:flutter/material.dart';
import 'package:objectbox/objectbox.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../packages/usfm/usfm.dart';
import '../../../../common/data/bible_state.dart';
import '../../../../common/data/optional.dart';
import '../../../select_version/domain/bible_version.dart';
import '../../translations/data/bible_repository.dart';
import '../../translations/domain/meta_book.dart';

ChangeNotifierProvider<BibleProvider> metaTranslationProvider(
  Box<BibleVersion> box,
  SharedPreferences prefs,
) =>
    ChangeNotifierProvider(
      create: (_) => BibleProvider(
        BibleRepository(
          box: box,
          prefs: prefs,
        ),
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
    _bible = await _repo.getBible(_state.versionId);

    if (_state.bookId != null) {
      _book = await _repo.getBook(_state.versionId, _state.bookId!);
    }

    notifyListeners();
  }

  late Bible _bible;
  Bible get bible => _bible;

  LazyBook? _book;
  LazyBook? get book => _book;

  Future<void> selectVersion(int id) async {
    if (id == _state.versionId) {
      return;
    }

    _state = _repo.setState(
      _state.copyWith(
        versionId: id,
      ),
    );

    _bible = await _repo.getBible(id);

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
}
