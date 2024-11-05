import 'dart:convert';

import 'package:flutter/services.dart';

import '../domain/meta_translation.dart';

class TranslationRepository {
  MetaTranslation? _translation;

  Future<MetaTranslation> getTranslation() async =>
      _translation ??= await _getTranslation();

  Future<MetaTranslation> _getTranslation() async {
    final c = await rootBundle.loadString('assets/text/kjv/meta.json');
    return MetaTranslation.fromJson(jsonDecode(c));
  }
}
