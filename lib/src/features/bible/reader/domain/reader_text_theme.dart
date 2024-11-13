import 'package:flutter/material.dart';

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
