import 'package:bible/src/features/reading_streak/domain/reading_day.dart';

class ReadingStreak {
  final int consecutiveDays;
  final List<ReadingDay> currentWeek;

  ReadingStreak({required this.consecutiveDays, required this.currentWeek});
}

// This is the value that gets read from storage
class ReadingStreakCounter {
  final int consecutiveDays;
  final DateTime lastDate;

  ReadingStreakCounter({required this.consecutiveDays, required this.lastDate});
}