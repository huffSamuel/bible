// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:riverpod_annotation/riverpod_annotation.dart';

// import '../../../common/ioc.dart';
// import '../../reader/data/providers/reader_color_scheme.dart';
// import '../domain/theme_mode.dart';
// import 'app_theme_service.dart';

// part 'app_theme.g.dart';

// @riverpod
// class EffectiveThemeMode extends _$EffectiveThemeMode {
//   final service = ioc<AppThemeModeService>();

//   @override
//   ThemeMode build() {
//     return service.get();
//   }

//   void set(ThemeMode mode) {
//     state = mode;

//     service.save(mode);
//   }
// }

// @riverpod
// class EffectiveAppThemeMode extends _$EffectiveAppThemeMode {
//   @override
//   AppThemeMode build() {
//     return AppThemeMode.app;
//   }

//   void set(AppThemeMode themeState) {
//     state = themeState;
//   }
// }

// @Riverpod(dependencies: [
//   EffectiveAppThemeMode,
//   EffectiveThemeMode,
//   EffectiveReaderColorScheme,
// ])
// ThemeMode appThemeMode(Ref ref) {
//   final themeState = ref.watch(effectiveAppThemeModeProvider);
//   final themeMode = ref.watch(effectiveThemeModeProvider);
//   final readerTheme = ref.watch(effectiveReaderColorSchemeProvider);

//   ThemeMode mode = switch (themeState) {
//     AppThemeMode.app => themeMode,
//     AppThemeMode.reader => switch (readerTheme?.colorScheme.brightness) {
//         Brightness.light => ThemeMode.light,
//         Brightness.dark => ThemeMode.dark,
//         _ => themeMode,
//       }
//   };

//   final overlayStyle = switch(mode) {
//     ThemeMode.light => SystemUiOverlayStyle.light,
//     ThemeMode.dark => SystemUiOverlayStyle.dark,
//     _ => null,
//   };

//   if (overlayStyle != null) {
//     SystemChrome.setSystemUIOverlayStyle(overlayStyle);
//   }

//   return mode;
// }

// @Riverpod(dependencies: [
//   EffectiveAppThemeMode,
//   EffectiveThemeMode,
//   EffectiveReaderColorScheme,
// ])
// ColorScheme? appColorScheme(Ref ref) {
//   final themeState = ref.watch(effectiveAppThemeModeProvider);
//   final readerTheme = ref.watch(effectiveReaderColorSchemeProvider);

//   switch (themeState) {
//     case AppThemeMode.app:
//       return null;
//     case AppThemeMode.reader:
//       return readerTheme?.colorScheme;
//   }
// }
