import 'dart:convert';

import 'package:flutter/services.dart';

import '../domain/meta_book.dart';

class TranslationRepository {
  MetaBible? _translation;

  Future<MetaBible> getTranslation(String abbreviation) async {
    if (_translation?.abbreviation == abbreviation) {
      return _translation!;
    }

    _translation = await _getTranslation(abbreviation);
    return _translation!;
  }

  Future<MetaBible> _getTranslation(String abbreviation) async {
    final c =
        await rootBundle.loadString('assets/text/${abbreviation.toLowerCase()}/meta.json');
    return MetaBible.fromJson(jsonDecode(c));
  }
}
