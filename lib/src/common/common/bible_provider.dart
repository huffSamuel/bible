import '../data/bible_state.dart';
import '../../features/select_version/domain/bible_version.dart';
import 'package:flutter/material.dart';
import 'package:objectbox/objectbox.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/bible/translations/data/translation_repository.dart';
import '../../features/bible/translations/domain/meta_book.dart';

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
    _state = _repo.getState();
    selectTranslation(_state.versionId);
  }

  Bible? _translation;
  Bible? get translation => _translation;

  void selectTranslation(int id) {
    _state = _repo.setState(_state.copyWith(versionId: id));

    _repo.getBible(id).then((t) {
      _translation = t;
      notifyListeners();
    });
  }
}
