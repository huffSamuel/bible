import 'package:freezed_annotation/freezed_annotation.dart';

part 'reading_streak.freezed.dart';
part 'reading_streak.g.dart';

@freezed
abstract class ReadingStreak with _$ReadingStreak {
  const factory ReadingStreak({
    required int count,
    DateTime? lastInteraction,
  }) = _ReadingStreak;

  factory ReadingStreak.zero() => ReadingStreak(count: 0);

  factory ReadingStreak.fromJson(Map<String, dynamic> json) =>
      _$ReadingStreakFromJson(json);
}
