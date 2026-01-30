import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ReaderTextStyleOption {
  final String? fontFamily;
  final String name;
  final double? wordSpacing;
  final double? height;
  final double? fontSize;

  TextStyle get textStyle => TextStyle(
      fontFamily: fontFamily,
      wordSpacing: wordSpacing,
      height: height,
      fontSize: fontSize);

  const ReaderTextStyleOption({
    this.fontFamily,
    required this.name,
    this.wordSpacing,
    this.height,
    this.fontSize,
  });
}

final defaultReaderTextStyle = ReaderTextStyleOption(
    fontFamily: GoogleFonts.montserratTextTheme().displayMedium!.fontFamily,
    name: 'Default',
    wordSpacing: 0.75,
    height: 1.6,
    fontSize: 18.0,
  );

final List<ReaderTextStyleOption> readerTextStyleOptions = [
  defaultReaderTextStyle,
  ReaderTextStyleOption(
    fontFamily: 'OpenDyslexic',
    name: 'OpenDyslexic',
    wordSpacing: null,
    height: 1,
    fontSize: 16.0,
  ),
  ReaderTextStyleOption(
    fontFamily: 'Arvo',
    name: 'Arvo',
    wordSpacing: 1,
    height: 1,
    fontSize: 16.0,
  ),
];
