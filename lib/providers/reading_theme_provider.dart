import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/extensions/brightness_extension.dart';
import '../presentation/shared/theme_provider.dart';
import '../presentation/bible/reader/options/reader_theme.dart';

const _scaleStep = 0.05;

final readingThemeProvider = ChangeNotifierProvider(
  create: (c) => ReadingThemeProvider(
    c.read<ThemeProvider>(),
  ),
);

class ReaderTextTheme {
  final String fontFamily;
  final double? wordSpacing;
  final double? height;
  final double? fontSize;

  const ReaderTextTheme({
    required this.fontFamily,
    this.wordSpacing,
    this.height,
    this.fontSize,
  });

  const ReaderTextTheme.montserrat()
      : fontFamily = 'Montserrat',
        wordSpacing = 0.75,
        height = 1.55,
        fontSize = 16.0;

  const ReaderTextTheme.openDyslexic()
      : fontFamily = 'OpenDyslexic',
        wordSpacing = null,
        height = 1.55,
        fontSize = 16;

  const ReaderTextTheme.arvo()
      : fontFamily = 'Arvo',
        wordSpacing = 1.25,
        height = 1.55,
        fontSize = 16.0;

  TextStyle merge(TextStyle style) {
    return style.copyWith(
      wordSpacing: wordSpacing,
      height: height,
      fontSize: fontSize,
      fontFamily: fontFamily,
    );
  }
}

class ReadingThemeProvider with ChangeNotifier {
  ReadingThemeProvider(ThemeProvider themeProvider)
      : _themeProvider = themeProvider,
        _theme = ReaderThemes.all[0];

  final ThemeProvider _themeProvider;

  ColorScheme _theme;

  double _scale = 1.0;
  double get scale => _scale;

  ReaderTextTheme _textTheme = ReaderTextTheme.montserrat();
  ReaderTextTheme get textTheme => _textTheme;

  List<String> fontFamilies = ['Montserrat', 'OpenDyslexic', 'Arvo'];

  ColorScheme get colorScheme => _theme;

  void setFontFamily(String family) {
    _textTheme = switch (family) {
      'Montserrat' => ReaderTextTheme.montserrat(),
      'OpenDyslexic' => ReaderTextTheme.openDyslexic(),
      'Arvo' => ReaderTextTheme.arvo(),
      _ => ReaderTextTheme(fontFamily: family)
    };
    notifyListeners();
  }

  void scaleUp() {
    _scale += _scaleStep;

    notifyListeners();
  }

  void scaleDown() {
    _scale -= _scaleStep;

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
