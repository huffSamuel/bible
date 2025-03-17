import 'dart:convert';

import 'package:bible/src/features/core/domain/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@injectable
class ThemeService {
  final SharedPreferences _sharedPreferences;

  ThemeService({required SharedPreferences sharedPreferences})
      : _sharedPreferences = sharedPreferences;

  Future<bool> save(AppThemeModel model) {
    return _sharedPreferences.setString(
      'app_theme',
      jsonEncode(model.toJson()),
    );
  }

  AppThemeModel get() {
    final value = _sharedPreferences.getString('app_theme');

    if (value == null) {
      return AppThemeModel(mode: ThemeMode.light);
    }

    return AppThemeModel.fromJson(jsonDecode(value));
  }
}
