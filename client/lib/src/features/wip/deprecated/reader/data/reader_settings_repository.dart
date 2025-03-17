import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/reader_settings.dart';

class ReaderSettingsRepository {
  final SharedPreferences prefs;

  ReaderSettingsRepository({required this.prefs});

  void set(ReaderSettings settings) async {
    prefs.setString(
      'reader_settings',
      jsonEncode(settings.toJson()),
    );
  }

  ReaderSettings get() {
    final json = prefs.getString('reader_settings');

    if (json == null) {
      return ReaderSettings();
    }

    return ReaderSettings.fromJson(
      jsonDecode(json),
    );
  }
}

