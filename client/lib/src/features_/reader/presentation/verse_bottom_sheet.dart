// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:line_awesome_flutter/line_awesome_flutter.dart';

// import '../data/providers/current_book.dart';

// class VerseBottomSheet extends ConsumerStatefulWidget {
//   final VoidCallback onDismiss;

//   const VerseBottomSheet({super.key, required this.onDismiss});

//   @override
//   ConsumerState<VerseBottomSheet> createState() => _VerseBottomSheetState();
// }

// class _VerseBottomSheetState extends ConsumerState<VerseBottomSheet> {
//   @override
//   Widget build(BuildContext context) {
//     final currentBook = ref.watch(currentBookProvider);

//     // TODO: Get verses
//     // TODO: Compute verse span

//     return Column(
//       mainAxisSize: MainAxisSize.min,
//       children: [
//         // Text(currentBook!.name + ' 23 : 1-4, 7', style: Theme.of(context).textTheme.headlineSmall),
//         const SizedBox(height: 24),
//         SizedBox(
//           height: 62,
//           child: ListView(
//             scrollDirection: Axis.horizontal,
//             children: [
//               SizedBox(width: 24),
//               TextButton(
//                 onPressed: () {},
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(
//                       LineAwesomeIcons.share_alt_solid,
//                       size: 38,
//                     ),
//                     SizedBox(height: 4),
//                     Text('Share'),
//                   ],
//                 ),
//               ),
//               TextButton(
//                 onPressed: () {},
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(
//                       LineAwesomeIcons.sticky_note,
//                       size: 38,
//                     ),
//                     SizedBox(height: 4),
//                     Text('Note'),
//                   ],
//                 ),
//               ),
//               TextButton(
//                 onPressed: () {},
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(
//                       LineAwesomeIcons.copy,
//                       size: 38,
//                     ),
//                     SizedBox(height: 4),
//                     Text('Copy'),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//         ),
//         SizedBox(height: 24.0),
//         // Divider(),
//         // TODO: Footnotes, crossreferences, etc
//       ],
//     );
//   }
// }
