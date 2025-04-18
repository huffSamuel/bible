import 'package:bible/src/features/core/data/async_init_service.dart';
import 'package:injectable/injectable.dart';

import '../../../extensions/date_time.dart';
import 'reading_streak_repository.dart';

@injectable
class ReadingStreakService implements AsyncInitService {
  final LastInteractionRepository _repo;

  ReadingStreakService({required LastInteractionRepository repo})
      : _repo = repo;

  @override
  Future<void> init() async {
    final today = DateTime.now().dateOnly();
    final lastInteractionDate = _repo.get();

    if (lastInteractionDate == null) {
      return;
    }

    final difference = today.difference(lastInteractionDate).inDays;

    if (difference > 1) {
      await _repo.delete();
    }
  }

  Future<void> interact() async {
    final today = DateTime.now().dateOnly();
    final lastInteractionDate = _repo.get();

    final diff = lastInteractionDate == null ? 1 : lastInteractionDate.difference(today).inDays;

    if (diff >= 1 && diff <= 2) {
      await _repo.set(today);
    }
  }

  int getCurrentStreak() {
    final lastInteractionDate = _repo.get();

    if (lastInteractionDate == null) {
      return 0;
    }

    final today = DateTime.now().dateOnly();

    return today.difference(lastInteractionDate).inDays + 1;
  }
}
