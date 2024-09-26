import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../../../data/extensions/brightness_extension.dart';
import '../../shared/theme_provider.dart';
import 'options/reader_theme.dart';

const _scaleStep = 0.05;

SingleChildWidget get readingThemeProvider => ChangeNotifierProvider(
    create: (c) => ReadingThemeProvider(c.read<ThemeProvider>()));

class ReadingThemeProvider with ChangeNotifier {
  final ThemeProvider _themeProvider;

  ReadingThemeProvider(ThemeProvider themeProvider)
      : _themeProvider = themeProvider,
        _theme = ReaderThemes.all[0];

  ColorScheme _theme;
  double scale = 1.0;
  String _fontFamily = 'Montserrat';

  List<String> fontFamilies = ['Montserrat', 'OpenDyslexic', 'Arvo'];

  TextScaler get textScaler => TextScaler.linear(scale);
  TextStyle get textStyle => TextStyle(
        fontFamily: _fontFamily,
      );
  String get fontFamily => _fontFamily;
  ColorScheme get colorScheme => _theme;

  void setFontFamily(String family) {
    _fontFamily = family;
    notifyListeners();
  }

  void scaleUp() {
    scale = scale + _scaleStep;
    notifyListeners();
  }

  void scaleDown() {
    scale = scale - _scaleStep;
    notifyListeners();
  }

  void setTheme(ColorScheme theme) {
    if (theme == _theme) {
      return;
    }
    
    _themeProvider.setThemeMode(theme.brightness.toThemeMode());

    _theme = theme;
    notifyListeners();
  }
}
