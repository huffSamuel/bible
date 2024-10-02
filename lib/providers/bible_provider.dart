import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/bible/bible_repository.dart';
import '../data/bible/meta.dart';

final translationMetadataProvider = ChangeNotifierProvider(
  create: (context) => TranslationMetadataProvider(
    context.read<BibleRepository>(),
  ),
  lazy: false,
);

class TranslationMetadataProvider with ChangeNotifier {
  TranslationMetadataProvider(BibleRepository repository)
      : _repository = repository {
    setTranslation();
  }

  final BibleRepository _repository;

  MetaTranslation? get translation => _translation;
  MetaTranslation? _translation;

  void setTranslation() {
    _repository.getTranslation().then((t) {
      _translation = t;
      notifyListeners();
    });
  }
}
