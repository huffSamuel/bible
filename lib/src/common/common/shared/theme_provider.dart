import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../extensions/theme_mode_extension.dart';
import '../../../features/theme/colors.dart';

final themeProvider = ChangeNotifierProvider(create: (_) => ThemeProvider());

class ThemeProvider with ChangeNotifier {
  ThemeData get light => lightTheme;
  ThemeData get dark => darkTheme;

  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  void setThemeMode(ThemeMode mode) {
    if (mode == _themeMode) {
      return;
    }

    _themeMode = mode;

    SystemChrome.setSystemUIOverlayStyle(mode.map(
      light: SystemUiOverlayStyle.dark,
      dark: SystemUiOverlayStyle.light,
    ));

    notifyListeners();
  }
}
