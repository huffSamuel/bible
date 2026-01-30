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
  extensions: [
    SettingSwitchThemeData(
      highlightColor: const Color.fromARGB(145, 180, 230, 253),
    ),
  ],
);

ThemeData dark(ColorScheme? colorScheme) => _create(
  ThemeData.dark(),
  colorScheme ?? _defaultDarkColorScheme,
  extensions: [
    SettingSwitchThemeData(
      highlightColor: const Color.fromARGB(170, 0, 91, 133),
    ),
  ],
);

ThemeData _create(
  ThemeData root,
  ColorScheme colorScheme, {
  List<ThemeExtension<dynamic>> extensions = const [],
}) {
  final theme = root.copyWith(
    scaffoldBackgroundColor: colorScheme.surface,
    colorScheme: colorScheme.copyWith(
      onSurface: root.brightness == Brightness.light
          ? notQuiteBlack
          : notQuiteWhite,
    ),
    extensions: extensions,
  );

  var textTheme = GoogleFonts.montserratTextTheme(theme.textTheme);

  return theme.copyWith(
    textTheme: textTheme.merge(
      TextTheme(
        bodyLarge: TextStyle(
          inherit: true,
          fontWeight: FontWeight.w600,
          fontSize: 18,
        ),
      ),
    ),
  );
}

class SettingSwitchThemeData extends ThemeExtension<SettingSwitchThemeData> {
  final Color? highlightColor;

  SettingSwitchThemeData({required this.highlightColor});

  @override
  ThemeExtension<SettingSwitchThemeData> copyWith({Color? highlightColor}) {
    return SettingSwitchThemeData(
      highlightColor: highlightColor ?? this.highlightColor,
    );
  }

  @override
  ThemeExtension<SettingSwitchThemeData> lerp(
    SettingSwitchThemeData? other,
    double t,
  ) {
    if (other == null) {
      return this;
    }

    return SettingSwitchThemeData(
      highlightColor: Color.lerp(highlightColor, other.highlightColor, t),
    );
  }
}
