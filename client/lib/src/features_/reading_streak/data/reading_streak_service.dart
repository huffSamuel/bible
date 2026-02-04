// import 'package:injectable/injectable.dart';

// import '../../../core/extensions/date_time.dart';
// import '../../core/data/async_init_service.dart';
// import '../domain/reading_streak.dart';
// import 'reading_streak_repository.dart';

// @injectable
// class ReadingStreakService implements AsyncInitService {
//   @factoryMethod
//   static Future<ReadingStreakService> crate(
//       ReadingStreakRepository repo) async {
//     final svc = ReadingStreakService(repo);

//     await svc.init();

//     return svc;
//   }

//   final ReadingStreakRepository _repo;

//   const ReadingStreakService(ReadingStreakRepository repo) : _repo = repo;

//   @override
//   Future<void> init() async {
//     print('init reading streak');
//     final today = DateTime.now().dateOnly();
//     final currentStreak = _repo.getCurrent();

//     if (currentStreak.lastInteraction == null) {
//       return;
//     }

//     final difference = today.difference(currentStreak.lastInteraction!).inDays;

//     // If the streak is broken, delete the current streak
//     // Otherwise, do nothing.
//     if (difference > 1) {
//       await _repo.delete();
//     }
//   }

//   Future<ReadingStreak> interact() async {
//     final today = DateTime.now().dateOnly();
//     final currentStreak = _repo.getCurrent();

//     if (currentStreak.lastInteraction == today) {
//       return currentStreak;
//     }

//     final newStreak = currentStreak.copyWith(
//       count: currentStreak.count + 1,
//       lastInteraction: today,
//     );

//     await _repo.update(newStreak);

//     return newStreak;
//   }

//   ReadingStreak getCurrentStreak() {
//     return _repo.getCurrent();
//   }
// }
