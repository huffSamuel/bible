import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../bible/data/bible_repository.dart';
import '../bible/domain/meta_translation.dart';

final metaTranslationProvider = ChangeNotifierProvider(
  create: (_) => MetaTranslationProvider(
    BibleRepository(),
  ),
  lazy: false,
);

class MetaTranslationProvider with ChangeNotifier {
  final BibleRepository _repo;

  MetaTranslationProvider(this._repo) {
    selectTranslation('');
  }

  MetaTranslation? _translation;
  MetaTranslation? get translation => _translation;

  void selectTranslation(String abbr) {
    _repo.getTranslation().then((t) {
      _translation = t;
      notifyListeners();
    });
  }
}
