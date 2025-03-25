import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@injectable
class AppThemeModeService {
  final SharedPreferences _sharedPreferences;

  AppThemeModeService({required SharedPreferences sharedPreferences})
      : _sharedPreferences = sharedPreferences;

  Future<bool> save(ThemeMode model) {
    return _sharedPreferences.setString(
      'app_theme',
      model.name,
    );
  }

  ThemeMode get() {
    final value = _sharedPreferences.getString('app_theme');

    return ThemeMode.values.asNameMap()[value] ?? ThemeMode.light;
  }
}
