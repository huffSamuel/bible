import 'dart:convert';

import 'package:bible/src/features/select_book_chapter/domain/select_book_state.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SelectBookChapterRepository {
  final SharedPreferences _prefs;

  SelectBookChapterRepository({
    required SharedPreferences prefs,
  }) : _prefs = prefs;

  SelectBookState getState() {
    final str = _prefs.getString('select_book_chapter_state');

    if (str == null) {
      return SelectBookState();
    }

    return SelectBookState.fromJson(jsonDecode(str));
  }

  SelectBookState setState(SelectBookState state) {
    _prefs.setString('select_book_chapter_state', jsonEncode(state.toJson()));

    return state;
  }
}
