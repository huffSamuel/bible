import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

const _scaleStep = 0.05;

SingleChildWidget get readingThemeProvider =>
    ChangeNotifierProvider(create: (_) => ReadingThemeProvider());

class ReadingThemeProvider with ChangeNotifier {
  double scale = 1.0;
  String _fontFamily = 'Montserrat';
  Color color = Colors.black;

  List<String> fontFamilies = [
    'Montserrat',
    'OpenDyslexic',
  ];
  TextScaler get textScaler => TextScaler.linear(scale);
  TextStyle? get textStyle => TextStyle(
        color: color,
        fontFamily: _fontFamily,
      );
  String get fontFamily => _fontFamily;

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
}

class ReaderStyle extends ThemeExtension<ReaderStyle> {
  final Color? backgroundColor;
  final Color? foregroundColor;

  ReaderStyle({
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  ThemeExtension<ReaderStyle> copyWith({
    Color? foregroundColor,
    Color? backgroundColor,
  }) {
    return ReaderStyle(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      foregroundColor: foregroundColor ?? this.foregroundColor,
    );
  }

  @override
  ThemeExtension<ReaderStyle> lerp(
      covariant ThemeExtension<ReaderStyle>? other, double t) {
    if (other is! ReaderStyle) {
      return this;
    }
    return ReaderStyle(
      foregroundColor: Color.lerp(foregroundColor, other.foregroundColor, t),
      backgroundColor: Color.lerp(backgroundColor, other.backgroundColor, t),
    );
  }
}
