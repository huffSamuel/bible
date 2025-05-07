import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../common/ioc.dart';
import '../domain/reading_streak.dart';

const _readingStreak = 'reading_streak';
const _bestReadingStreak = 'best_reading_streak';

@injectable
class ReadingStreakRepository {
  final _sharedPreferences = ioc<SharedPreferences>();

  ReadingStreak getCurrent() {
    final json = _sharedPreferences.getString(_readingStreak);

    return json == null
        ? ReadingStreak.zero()
        : ReadingStreak.fromJson(jsonDecode(json));
  }

  int getBest() {
    return _sharedPreferences.getInt(_bestReadingStreak) ?? 0;
  }

  Future<void> _setBest(int count) {
    return _sharedPreferences.setInt(_bestReadingStreak, count);
  }

  Future<void> delete() async {
    await _sharedPreferences.remove(_readingStreak);
  }

  Future<void> update(ReadingStreak streak) async {
    final best = getBest();

    await _sharedPreferences.setString(
      _readingStreak,
      jsonEncode(streak.toJson()),
    );

    if (streak.count > best) {
      await _setBest(streak.count);
    }
  }
}
