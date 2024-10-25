import 'package:bible/src/features/reading_streak/domain/reading_day.dart';
import 'package:bible/src/features/reading_streak/domain/reading_streak.dart';
import 'package:intl/intl.dart';

final _format = DateFormat('ccccc');

class ReadingStreakRepository {
  ReadingStreak get() {
    final today = DateTime.now();
    var start = DateTime.now();

    while (start.weekday != DateTime.monday) {
      start = start.subtract(Duration(days: 1));
    }

    final days = <ReadingDay>[];
    for (int i = 0; i < 7; ++i) {
      final day = start.add(Duration(days: i));

      // TODO: These need to come from the repository
      days.add(
        ReadingDay(
          isFuture: day.isAfter(today),
          isRead: i < 4 && i % 2 == 0,
          abbreviation: _format.format(day),
        ),
      );
    }

    return ReadingStreak(
      consecutiveDays: 19,
      currentWeek: days,
    );
  }
}
