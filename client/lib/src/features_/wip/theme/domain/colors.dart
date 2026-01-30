import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../../core/extensions/brightness_extension.dart';

const notQuiteWhite = Color(0xfff8f7f6);
const notQuiteBlack = Color(0xff0d0b09);

final lightScheme = create(
  seedColor: notQuiteWhite,
);

final darkScheme = create(
  seedColor: notQuiteBlack,
  brightness: Brightness.dark,
  variant: DynamicSchemeVariant.fidelity,
);

final montserrat = GoogleFonts.montserratTextTheme();
final montserratDark =
    GoogleFonts.montserratTextTheme(ThemeData.dark().textTheme);

ColorScheme create({
  required Color seedColor,
  Brightness brightness = Brightness.light,
  DynamicSchemeVariant variant = DynamicSchemeVariant.tonalSpot,
}) =>
    ColorScheme.fromSeed(
      seedColor: seedColor,
      onSurface: brightness.map(
        dark: notQuiteWhite,
        light: notQuiteBlack,
      ),
      brightness: brightness,
      dynamicSchemeVariant: variant,
    );

ThemeData createThemeData(ColorScheme scheme) => ThemeData(
      brightness: scheme.brightness,
      colorScheme: scheme,
      textTheme:
          scheme.brightness == Brightness.light ? montserrat : montserratDark,
      useMaterial3: true,
    );

ThemeData get lightTheme => createThemeData(lightScheme);
ThemeData get darkTheme => createThemeData(darkScheme);
