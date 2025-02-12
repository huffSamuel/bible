import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/reader_state.dart';

class ReaderStateRepository {
  final SharedPreferences prefs;

  ReaderStateRepository({required this.prefs});

  ReaderState set(ReaderState state) {
    prefs.setString(
      'reader_state',
      jsonEncode(state.toJson()),
    );

    return state;
  }

  ReaderState get() {
    final json = prefs.getString('reader_state');

    if (json == null) {
      return ReaderState();
    }

    return ReaderState.fromJson(
      jsonDecode(json),
    );
  }
}
