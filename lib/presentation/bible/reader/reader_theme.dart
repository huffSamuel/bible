import 'package:flutter/material.dart';

// TODO: Switching brightness should change app brightness

class ReaderThemes {
  static const all = [
    ReaderTheme(
      paperColor: Color(0xffedfef6),
      fontColor: Color(0xff032214),
      brightness: Brightness.light,
    ),
    ReaderTheme(
      paperColor: Color(0xffeef0fe),
      fontColor: Color(0xff02061e),
      brightness: Brightness.light,
    ),
    ReaderTheme(
      paperColor: Color(0xfffbe8d6),
      fontColor: Color(0xff0e0a06),
      brightness: Brightness.light,
    ),
    ReaderTheme(
      paperColor: Color(0xff09040d),
      fontColor: Color(0xffece4f4),
      brightness: Brightness.dark,
    ),
    ReaderTheme(
      paperColor: Color(0xff18080a),
      fontColor: Color(0xfff4dcde),
      brightness: Brightness.dark,
    )
  ];
}

@immutable
class ReaderTheme extends ThemeExtension<ReaderTheme> {
  final Color? paperColor;
  final Color? fontColor;
  final Brightness brightness;

  const ReaderTheme({
    this.paperColor,
    this.fontColor,
    required this.brightness,
  });

  factory ReaderTheme.fromTheme(ThemeData theme) {
    return ReaderTheme(
      fontColor: theme.colorScheme.onSurface,
      paperColor: theme.colorScheme.surface,
      brightness: theme.brightness,
    );
  }

  bool equals(ReaderTheme? other) {
    if (other == null) {
      return false;
    }
    
    return other.paperColor == paperColor && other.fontColor == fontColor && other.brightness == brightness;
  }

  @override
  ThemeExtension<ReaderTheme> copyWith({
    Color? paperColor,
    Color? fontColor,
    Brightness? brightness,
  }) {
    return ReaderTheme(
      paperColor: paperColor ?? this.paperColor,
      fontColor: fontColor ?? this.fontColor,
      brightness: brightness ?? this.brightness,
    );
  }

  @override
  ThemeExtension<ReaderTheme> lerp(
    covariant ThemeExtension<ReaderTheme>? other,
    double t,
  ) {
    if (other is! ReaderTheme) {
      return this;
    }

    return ReaderTheme(
      fontColor: Color.lerp(fontColor, other.fontColor, t),
      paperColor: Color.lerp(paperColor, other.paperColor, t),
      brightness: other.brightness,
    );
  }
}
