import 'package:bible/data/extensions/theme_mode_extension.dart';
import 'package:bible/presentation/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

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
