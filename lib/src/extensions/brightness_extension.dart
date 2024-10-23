import 'package:flutter/material.dart';

extension BrightnessExtensions on Brightness {
  ThemeMode toThemeMode() => map(dark: ThemeMode.dark, light: ThemeMode.light);

  T map<T>({
    required T dark,
    required T light,
  }) =>
      this == Brightness.dark ? dark : light;
}
