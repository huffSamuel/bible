import 'dart:collection';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../domain/colors.dart';
import '../domain/reader_color_scheme.dart';
import '../domain/theme_settings.dart';

@injectable
class ThemeRepository {
  final SharedPreferences prefs;

  final readerSchemes = [
    ReaderColorScheme(id: 1, colorScheme: lightScheme),
    ReaderColorScheme(
        id: 2,
        colorScheme: create(
          seedColor: const Color.fromARGB(255, 49, 1, 6),
        )),
    ReaderColorScheme(
        id: 3,
        colorScheme: create(
          seedColor: const Color(0xfff5edd6),
        )),
    ReaderColorScheme(id: 4, colorScheme: darkScheme),
    ReaderColorScheme(
      id: 5,
      colorScheme: create(
          seedColor: const Color.fromARGB(255, 9, 9, 13),
          brightness: Brightness.dark,
          variant: DynamicSchemeVariant.fruitSalad),
    ),
  ];

  ThemeRepository({required this.prefs});

  ThemeSettings getThemeSettings() {
    final json = prefs.getString('theme_settings');

    if (json == null) {
      return ThemeSettings();
    }

    return ThemeSettings.fromJson(jsonDecode(json));
  }

  void setThemeSettings(ThemeSettings settings) {
    prefs.setString('theme_settings', jsonEncode(settings.toJson()));
  }

  ReaderColorScheme getReaderColorScheme(int id) {
    return readerSchemes.singleWhere((x) => x.id == id);
  }

  UnmodifiableListView<ReaderColorScheme> getAllReaderColorSchemes() {
    return UnmodifiableListView(readerSchemes);
  }
}
