import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../common/ioc.dart';
import '../domain/app_theme.dart';
import 'theme_service.dart';

part 'app_theme.g.dart';

@riverpod
class AppTheme extends _$AppTheme {
  final service = ioc<ThemeService>();

  @override
  AppThemeModel build() {
    return service.get();
  }

  void set(ThemeMode mode) {
    state = AppThemeModel(mode: mode);

    service.save(state);
  }
}

// TODO: Consider a service backed provider to automatically handle ioc of the dependent service