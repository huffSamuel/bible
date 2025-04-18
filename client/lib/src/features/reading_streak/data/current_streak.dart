import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../common/ioc.dart';
import 'reading_streak_service.dart';

part 'current_streak.g.dart';

@riverpod
class CurrentStreak extends _$CurrentStreak {
  final _service = ioc<ReadingStreakService>();

  @override
  int build() {
    return _service.getCurrentStreak();
  }

  Future<void> interact() async {
    await _service.interact();

    state = _service.getCurrentStreak();
  }
}
