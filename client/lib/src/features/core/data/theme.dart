import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const notQuiteWhite = Color(0xfff8f7f6);
const notQuiteBlack = Color(0xff0d0b09);

final _defaultLightColorScheme = ColorScheme.fromSeed(
  seedColor: notQuiteWhite,
  dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
);

final _defaultDarkColorScheme = ColorScheme.fromSeed(
  seedColor: notQuiteBlack,
  brightness: Brightness.dark,
  dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
);

ThemeData light(ColorScheme? colorScheme) => _create(
      ThemeData.light(),
      colorScheme ?? _defaultLightColorScheme,
    );

ThemeData dark(ColorScheme? colorScheme) => _create(
      ThemeData.dark(),
      colorScheme ?? _defaultDarkColorScheme,
    );

ThemeData _create(ThemeData root, ColorScheme colorScheme) {
  final theme = root.copyWith(
    scaffoldBackgroundColor: colorScheme.surface,
    colorScheme: colorScheme.copyWith(
      onSurface:
          root.brightness == Brightness.light ? notQuiteBlack : notQuiteWhite,
    ),
  );

  var textTheme = GoogleFonts.montserratTextTheme(theme.textTheme);

  return theme.copyWith(
    textTheme: textTheme,
  );
}
