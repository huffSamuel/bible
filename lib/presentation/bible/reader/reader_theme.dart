import 'package:flutter/material.dart';

// TODO: Named factories for predefined themes
// TODO: Switching brightness should change app brightness
// TODO: Adapt to system brightness automatically
// TODO: Name (default, ice, verdant, etc...)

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

  @override
  ThemeExtension<ReaderTheme> copyWith({
    Color? paperColor,
    Color? fontColor,
    Brightness? themeMode,
  }) {
    return ReaderTheme(
      paperColor: paperColor ?? this.paperColor,
      fontColor: fontColor ?? this.fontColor,
      brightness: themeMode ?? this.brightness,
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
