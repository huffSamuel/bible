// import 'dart:math' as math;

// import 'package:flutter/material.dart';
// import 'package:line_awesome_flutter/line_awesome_flutter.dart';

// import '../domain/reading_streak.dart';

// class ReadingStreakWeek extends StatelessWidget {
//   final streak = ReadingStreak(
//     count: 12,
//     lastInteraction: DateTime.now(),
//   );

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context).textTheme;

//     return Column(
//       children: [
//         Row(
//           children: [
//             Icon(
//               LineAwesomeIcons.fire_alt_solid,
//               size: 64,
//               color: Colors.red,
//             ),
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   streak.count.toString(),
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
//         SizedBox(height: 12),
//         // Padding(
//         //   padding: const EdgeInsets.symmetric(horizontal: 10.0),
//         //   child: Row(
//         //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         //     children: streak.currentWeek.map((x) => ReadingStreakDay()).toList(),
//         //   ),
//         // ),
//         SizedBox(height: 8)
//       ],
//     );
//   }
// }

// class ReadingStreakDay extends StatelessWidget {
//   const ReadingStreakDay({
//     super.key,
//   });

//   Widget get _unchecked => Icon(
//         Icons.circle_outlined,
//         color: Colors.grey[600],
//       );

//   Widget get _checked => Icon(
//         Icons.check_circle_rounded,
//         color: Colors.green,
//       );

//   Widget get _missed => Transform.rotate(
//         angle: 0.25 * math.pi,
//         child: Icon(
//           Icons.add_circle_outline,
//           color: const Color.fromARGB(255, 183, 46, 36),
//         ),
//       );

//   @override
//   Widget build(BuildContext context) {
//     Widget check;

//     check = _missed;

//     return Column(
//       children: [
//         check,
//         const SizedBox(height: 4),
//         DefaultTextStyle(
//           style: TextStyle(
//             color: Colors.grey[600],
//           ),
//           child: Text(''),
//         ),
//       ],
//     );
//   }
// }
