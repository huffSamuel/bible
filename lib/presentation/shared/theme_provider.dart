import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ThemeProvider with ChangeNotifier {
  ThemeData get light => _createTheme();
  ThemeData get dark => _createDarkTheme();

  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }
}

ThemeData _createTheme() {
  return ThemeData(
    primaryColor: Color(0xf8f7f6),
    brightness: Brightness.light,
    useMaterial3: true,
    textTheme: GoogleFonts.montserratTextTheme(),
  );
}

ThemeData _createDarkTheme() {
  return ThemeData(
    primaryColor: Color(0xf8f7f6),
    brightness: Brightness.dark,
    useMaterial3: true,
    textTheme: GoogleFonts.montserratTextTheme(),
  );
}