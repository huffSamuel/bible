import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../features/bible/translations/domain/meta_translation.dart';
import 'meta_translation_provider.dart';

final metaBookProvider =
    ChangeNotifierProxyProvider<MetaTranslationProvider, MetaBookProvider>(
  create: (_) => MetaBookProvider(null),
  update: (_, translation, __) => MetaBookProvider(translation),
);

class MetaBookProvider with ChangeNotifier {
  MetaBookProvider(this._provider) {
    if (_provider != null) {
      selectBook('GEN');
    }
  }

  final MetaTranslationProvider? _provider;

  MetaBook? _meta;

  MetaBook? get book => _meta;

  void selectBook(String id) {
    if (_provider != null && _provider.translation != null) {
      final meta = _provider.translation!.books.singleWhere((x) => x.id == id);

      _meta = meta;

      notifyListeners();
    }
  }
}
