import 'package:bible/src/common/data/bible_state.dart';
import 'package:bible/src/features/select_version/domain/bible_version.dart';
import 'package:flutter/material.dart';
import 'package:objectbox/objectbox.dart';
import 'package:provider/provider.dart';

import '../../features/bible/translations/data/translation_repository.dart';
import '../../features/bible/translations/domain/meta_book.dart';

ChangeNotifierProvider<BibleProvider> metaTranslationProvider(
        Box<BibleVersion> box) =>
    ChangeNotifierProvider(
      create: (_) => BibleProvider(
        BibleRepository(
          box: box,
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
    _repo.getBible(id).then((t) {
      _translation = t;
      notifyListeners();
    });
  }
}
