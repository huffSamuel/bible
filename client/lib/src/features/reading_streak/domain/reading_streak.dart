import 'package:bible/src/extensions/date_time.dart';

class ReadingStreak {
  final int count;
  final DateTime lastCheckIn;

  ReadingStreak({
    required this.count,
    required DateTime lastCheckIn,
  }) : lastCheckIn = lastCheckIn.dateOnly();
}
