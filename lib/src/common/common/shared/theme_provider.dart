import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../features/theme/colors.dart';

final themeProvider = ChangeNotifierProvider(create: (_) => ThemeProvider());

// There are 2 main themes, reader theme and app theme.
// App theme is driven by reader theme, e.g. darkness

enum SchemeMode {
  app,
  reader,
}

class ThemeProvider with ChangeNotifier {
  ColorScheme readerColorScheme = lightScheme;
  ColorScheme _appColorScheme = lightScheme;

  SchemeMode _schemeMode = SchemeMode.app;

  ColorScheme get _colorScheme =>
      _schemeMode == SchemeMode.app ? _appColorScheme : readerColorScheme;

  ThemeData get themeData => createThemeData(_colorScheme);

  void setSchemeMode(SchemeMode mode) {
    if (mode == _schemeMode) {
      return;
    }

    _schemeMode = mode;
    notifyListeners();
  }

  void setReaderScheme(ColorScheme scheme) {
    if (scheme == readerColorScheme) {
      return;
    }

    setAppBrightness(scheme.brightness);

    readerColorScheme = scheme;
    notifyListeners();
  }

  void setAppBrightness(Brightness brightness) {
    if (brightness == _appColorScheme.brightness) {
      return;
    }

    _appColorScheme = brightness == Brightness.dark ? darkScheme : lightScheme;
  }

  // void setThemeMode(ThemeMode mode) {
  //   if (mode == _themeMode) {
  //     return;
  //   }

  //   _themeMode = mode;

  //   SystemChrome.setSystemUIOverlayStyle(mode.map(
  //     light: SystemUiOverlayStyle.dark,
  //     dark: SystemUiOverlayStyle.light,
  //   ));

  //   notifyListeners();
  // }
}
