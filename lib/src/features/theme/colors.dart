import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../extensions/brightness_extension.dart';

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

ThemeData _create(ColorScheme scheme) => ThemeData(
      fontFamily: 'montserrat',
      colorScheme: scheme,
      textTheme: montserrat,
      useMaterial3: true,
    );

ThemeData get lightTheme => _create(lightScheme);
ThemeData get darkTheme => _create(darkScheme);
