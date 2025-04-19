import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/ioc.dart';
import '../domain/reading_streak.dart';

const _readingStreak = 'reading_streak';

@injectable
class ReadingStreakRepository {
  final _sharedPreferences = ioc<SharedPreferences>();

  ReadingStreak get() {
    final json = _sharedPreferences.getString(_readingStreak);

    return json == null
        ? ReadingStreak.zero()
        : ReadingStreak.fromJson(jsonDecode(json));
  }

  Future<void> delete() async {
    await _sharedPreferences.remove(_readingStreak);
  }

  Future<void> update(ReadingStreak streak) {
    return _sharedPreferences.setString(_readingStreak, jsonEncode(streak.toJson()));
  }
}
