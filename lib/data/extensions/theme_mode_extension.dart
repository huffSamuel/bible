import 'package:flutter/material.dart';

extension ThemeModeExtension on ThemeMode {
  T map<T>({
    required T light,
    required T dark,
  }) =>
      this == ThemeMode.dark ? dark : light;
}
