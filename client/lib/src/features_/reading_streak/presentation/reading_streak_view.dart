// import 'package:flutter/material.dart';
// import 'package:line_awesome_flutter/line_awesome_flutter.dart';

// import '../../../common/ioc.dart';
// import '../data/reading_streak_repository.dart';

// class ReadingStreakView extends StatelessWidget {
//   final _repository = ioc<ReadingStreakRepository>();

//   ReadingStreakView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final best = _repository.getBest();
//     final current = _repository.getCurrent();

//     return Scaffold(
//       appBar: AppBar(title: Text('Reading Streak')),
//       body: Center(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             SizedBox(
//               height: 200,
//               child: Placeholder(),
//             ),
//             Text(current.count.toString(),
//                 style: Theme.of(context).textTheme.displayLarge),
//             if (current.count >= best) Text('Your longest streak so far!'),
//             if (current.count < best)
//               Text('Keep going to beat your best streak!'),
//             SizedBox(height: 24),
//             Column(
//               children: [
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Container(
//                     decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(8)),
//                     padding: const EdgeInsets.symmetric(vertical: 12.0),
//                     child: IntrinsicHeight(
//                       child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceAround,
//                           children: [
//                             SizedBox(
//                               width: MediaQuery.of(context).size.width / 3,
//                               child: _BestStreak(bestStreak: best),
//                             ),
//                             VerticalDivider(
//                               color: Colors.black,
//                               endIndent: 10,
//                               indent: 10,
//                             ),
//                             SizedBox(
//                               width: MediaQuery.of(context).size.width / 3,
//                               child: _EarnedBadges(),
//                             )
//                           ]),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//             // Card showing all time best streak and achievements
//           ],
//         ),
//       ),
//     );
//   }
// }

// class _BestStreak extends StatelessWidget {
//   final int bestStreak;

//   const _BestStreak({required this.bestStreak});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(LineAwesomeIcons.trophy_solid),
//             SizedBox(width: 4),
//             Text(bestStreak.toString(), style: TextStyle(fontSize: 24)),
//           ],
//         ),
//         Text('Best streak')
//       ],
//     );
//   }
// }

// class _EarnedBadges extends StatelessWidget {
//   const _EarnedBadges();

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.center,
//       children: [
//         Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(LineAwesomeIcons.coins_solid),
//             SizedBox(width: 4),
//             Text('0', style: TextStyle(fontSize: 24)),
//           ],
//         ),
//         Text('Badges')
//       ],
//     );
//   }
// }
