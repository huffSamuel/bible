// import 'dart:collection';

// import 'package:flutter/material.dart';

// import 'shared/bottom_sheet_content.dart';
// import 'shared/separated_row.dart';

// class SelectionProvider with ChangeNotifier {
//   SelectionProvider(
//     this.context,
//     // TODO: Fix
//     dynamic readingStateProvider,
//   ) {
//     readingStateProvider.addListener(_updateLocation);
//   }
//   final BuildContext context;

//   PersistentBottomSheetController? _sheetController;
//   final List<String> _selected = [];
//   bool get anySelected => _selected.isNotEmpty;

//   UnmodifiableListView<String> get selected => UnmodifiableListView(_selected);

//   void _updateLocation() {
//     _selected.clear();
//   }

//   bool isSelected(String verse) {
//     return _selected.contains(verse);
//   }

//   bool toggle(String verse) {
//     if (_selected.contains(verse)) {
//       _selected.remove(verse);
//     } else {
//       _selected.add(verse);
//     }

//     _updateSheetState();

//     return true;
//   }

//   void select(String verse) {
//     _selected.add(verse);

//     _updateSheetState();
//   }

// // TODO: Move this out of the provider
//   void _updateSheetState() {
//     if (_selected.isNotEmpty && _sheetController == null) {
//       _sheetController = showBottomSheet(
//         showDragHandle: true,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.vertical(top: Radius.circular(24.0)),
//         ),
//         context: context,
//         builder: (context) => VerseBottomSheet(),
        
//       );
//     } else if (_selected.isEmpty) {
//       _sheetController?.close();
//       _sheetController = null;
//     }

//     notifyListeners();
//   }
// }

// class VerseBottomSheet extends StatelessWidget {
//   const VerseBottomSheet({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return BottomSheetContent(
//       child: SizedBox(
//         width: double.infinity,
//         height: 200,
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'Selected verses',
//               style: TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
//             ),
//             const SizedBox(height: 8.0),
//             SeparatedRow(
//               separatorBuilder: (c) => SizedBox(width: 8),
//               children: [
//                 Highlighter(color: Colors.red),
//                 Highlighter(color: Colors.blue),
//               ],
//             ),
//             SeparatedRow(
//               separatorBuilder: (c) => SizedBox(width: 8),
//               children: [
//                 TextButton(
//                   style: ButtonStyle(
//                     shape: WidgetStateProperty.all(
//                       RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(16),
//                       )
//                     )
//                   ),
//                   child: Column(children: [
//                     Icon(Icons.share),
//                     const SizedBox(height: 8),
//                     Text('Share')
//                   ]),
//                   onPressed: () {},
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class Highlighter extends StatelessWidget {
//   final Color color;
//   final double size;

//   const Highlighter({
//     super.key,
//     required this.color,
//     this.size = 36,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: size,
//       width: size,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         color: color,
//       ),
//     );
//   }
// }
// /*
//       TODO: 
//         - Display bottom sheet when any verse selected
//         - Hide bottom sheet when no verses selected
//         - Notes, highlighting, sharing, etc (Repository, Service, Provider)
//     */

// class SeparatedRow extends StatelessWidget {
//   final Widget Function(BuildContext context) separatorBuilder;
//   final List<Widget> children;

//   const SeparatedRow({
//     super.key,
//     required this.separatorBuilder,
//     required this.children,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final effectiveChildren = zip(
//       children,
//       List.generate(children.length, (i) => separatorBuilder(context)),
//     );

//     return Row(
//       children: effectiveChildren,
//     );
//   }
// }

// class SeparatedBuilder extends StatelessWidget {
//   final Widget Function(BuildContext, List<Widget>) builder;
//   final List<Widget> children;
//   final Widget Function(BuildContext) separatorBuilder;

//   const SeparatedBuilder({
//     super.key,
//     required this.builder,
//     required this.separatorBuilder,
//     required this.children,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final c = zip(
//       children,
//       List.generate(children.length, (i) => separatorBuilder(context)),
//     );

//     return builder(context, c);
//   }
// }

// List<T> zip<T>(List<T> a, List<T> b) {
//   assert(a.length == b.length, 'Collection lengths must be equal');

//   List<T> z = [];

//   for (int i = 0; i < a.length; ++i) {
//     z.add(a[i]);
//     z.add(b[i]);
//   }

//   return z;
// }