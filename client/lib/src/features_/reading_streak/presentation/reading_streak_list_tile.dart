// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:line_awesome_flutter/line_awesome_flutter.dart';

// import '../../../core/extensions/navigator_extension.dart';
// import '../data/current_streak.dart';
// import 'reading_streak_view.dart';

// class ReadingStreakListTile extends ConsumerWidget {
//   const ReadingStreakListTile({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final currentStreak = ref.watch(currentStreakProvider);

//     return ListTile(
//       title: ReadingStreakCounter(
//         streak: currentStreak.count,
//       ),
//       onTap: () => Navigator.of(context).pushView(ReadingStreakView()),
//       trailing: Icon(Icons.chevron_right_rounded),
//     );
//   }
// }

// class ReadingStreakCounter extends StatelessWidget {
//   final int streak;

//   const ReadingStreakCounter({
//     super.key,
//     required this.streak,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context).textTheme;

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Row(
//           children: [
//             ReadingStreakIcon(
//               streakCount: streak,
//             ),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   streak.toString(),
//                   style: theme.displaySmall!.copyWith(
//                     fontWeight: FontWeight.bold,
//                     height: 1,
//                     color: Theme.of(context).colorScheme.onSurface,
//                   ),
//                 ),
//                 Text(
//                   'day streak',
//                   style: theme.bodyLarge!.copyWith(
//                     color: Theme.of(context).colorScheme.onSurface,
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ],
//     );
//   }
// }

// class ReadingStreakIcon extends StatelessWidget {
//   final int streakCount;

//   const ReadingStreakIcon({
//     required this.streakCount,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Icon(
//       LineAwesomeIcons.fire_alt_solid,
//       size: 64,
//       color: Colors.red,
//     );
//   }
// }
