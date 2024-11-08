import 'dart:convert';

import 'package:flutter/services.dart';

import '../domain/meta_translation.dart';

class TranslationRepository {
  MetaTranslation? _translation;

  Future<MetaTranslation> getTranslation(String abbreviation) async {
    if (_translation?.abbreviation == abbreviation) {
      return _translation!;
    }

    _translation = await _getTranslation(abbreviation);
    return _translation!;
  }

  Future<MetaTranslation> _getTranslation(String abbreviation) async {
    final c =
        await rootBundle.loadString('assets/text/${abbreviation.toLowerCase()}/meta.json');
    return MetaTranslation.fromJson(jsonDecode(c));
  }
}
