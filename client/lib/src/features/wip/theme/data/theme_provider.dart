import 'package:bible/src/common/ioc.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/colors.dart';
import '../domain/reader_color_scheme.dart';
import '../domain/scheme_mode.dart';
import '../domain/theme_settings.dart';
import 'theme_repository.dart';

final themeProvider = Provider<ThemeProvider>((ref) {
  return ThemeProvider(repository: ioc());
});

@injectable
class ThemeProvider with ChangeNotifier {
  final ThemeRepository repository;

  late ThemeSettings _themeSettings;
  late ReaderColorScheme _readerColorScheme;

  ReaderColorScheme get readerColorScheme => _readerColorScheme;
  ColorScheme _appColorScheme = lightScheme;

  SchemeMode _schemeMode = SchemeMode.app;

  ThemeProvider({required this.repository}) {
    _themeSettings = repository.getThemeSettings();
    _applyReaderTheme(
      repository.getReaderColorScheme(_themeSettings.readerThemeId),
    );
  }

  ThemeData get themeData => createThemeData(
        _schemeMode == SchemeMode.app
            ? _appColorScheme
            : _readerColorScheme.colorScheme,
      );

  List<ReaderColorScheme> get readerColorSchemes =>
      repository.getAllReaderColorSchemes();

  void setSchemeMode(SchemeMode mode) {
    if (mode == _schemeMode) {
      return;
    }

    _schemeMode = mode;
    notifyListeners();
  }

  void setReaderScheme(ReaderColorScheme scheme) {
    if (scheme.id == readerColorScheme.id) {
      return;
    }

    repository.setThemeSettings(_themeSettings.copyWith(
      readerThemeId: scheme.id,
    ));

    _applyReaderTheme(scheme);
  }

  void _applyReaderTheme(ReaderColorScheme scheme) {
    if (scheme.colorScheme.brightness != _appColorScheme.brightness) {
      _appColorScheme = scheme.colorScheme.brightness == Brightness.dark
          ? darkScheme
          : lightScheme;
    }

    _readerColorScheme = scheme;
    notifyListeners();
  }
}
