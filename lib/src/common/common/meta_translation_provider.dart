import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../features/bible/translations/data/translation_repository.dart';
import '../../features/bible/translations/domain/meta_translation.dart';

final metaTranslationProvider = ChangeNotifierProvider(
  create: (_) => MetaTranslationProvider(
    TranslationRepository(),
  ),
  lazy: false,
);

class MetaTranslationProvider with ChangeNotifier {
  final TranslationRepository _repo;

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
