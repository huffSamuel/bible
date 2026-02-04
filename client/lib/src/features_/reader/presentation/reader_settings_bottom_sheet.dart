// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// void showReaderSettingsBottomSheet(BuildContext context) =>
//     showModalBottomSheet(
//       context: context,
//       builder: (_) => ReaderSettingsBottomSheet(),
//     );

// class ReaderSettingsBottomSheet extends ConsumerStatefulWidget {
//   const ReaderSettingsBottomSheet({super.key});

//   @override
//   ConsumerState<ReaderSettingsBottomSheet> createState() =>
//       _ReaderSettingsBottomSheetState();
// }

// class _ReaderSettingsBottomSheetState
//     extends ConsumerState<ReaderSettingsBottomSheet>
//     with SingleTickerProviderStateMixin {
//   late final TabController _controller;

//   @override
//   void initState() {
//     _controller = TabController(
//       length: 2,
//       vsync: this,
//     );
//     super.initState();
//   }

//   void _scaleUp(WidgetRef ref) {
//     ref.read(readerScaleProvider.notifier).scaleUp();
//   }

//   void _scaleDown(WidgetRef ref) {
//     ref.read(readerScaleProvider.notifier).scaleDown();
//   }

//   void _openFontTab() {
//     _controller.animateTo(1);
//   }

//   void _setReaderTextStyle(WidgetRef ref, ReaderTextStyleOption style) {
//     ref.read(readerTextStyleProvider.notifier).set(style);
//   }

//   void _openAllSettings(BuildContext context) {
//     Navigator.of(context).pop();
//     // Navigate to settings tab
//   }

//   @override
//   Widget build(BuildContext context) {
//     final canScaleUp = ref.watch(canScaleUpProvider);
//     final canScaleDown = ref.watch(canScaleDownProvider);
//     final readerTextStyle = ref.watch(readerTextStyleProvider);

//     return BottomSheet(
//       onClosing: () {},
//       builder: (_) {
//         return TabBarView(
//           physics: NeverScrollableScrollPhysics(),
//           controller: _controller,
//           children: [
//             Column(
//               children: [
//                 const SizedBox(height: 12.0),
//                 ListTile(
//                   title: Text('Font'),
//                   subtitle: Text(readerTextStyle?.name ?? 'Default'),
//                   trailing: Icon(Icons.chevron_right_rounded),
//                   onTap: _openFontTab,
//                 ),
//                 const SizedBox(height: 8),
//                 _FontScaleControl(
//                   scaleUp: canScaleUp ? () => _scaleUp(ref) : null,
//                   scaleDown: canScaleDown ? () => _scaleDown(ref) : null,
//                 ),
//                 // const SizedBox(height: 8),
//                 // _ReaderColorSchemeControl(
//                 //   options: [
//                 //     scheme.ReaderColorScheme(
//                 //       id: 1,
//                 //       colorScheme: ColorScheme.fromSeed(
//                 //         seedColor: const Color(0xfff5edd6),
//                 //       ),
//                 //     ),
//                 //     scheme.ReaderColorScheme(
//                 //       id: 1,
//                 //       colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
//                 //     ),
//                 //     scheme.ReaderColorScheme(
//                 //       id: 1,
//                 //       colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
//                 //     ),
//                 //     scheme.ReaderColorScheme(
//                 //       id: 2,
//                 //       colorScheme: ColorScheme.fromSeed(
//                 //         seedColor: const Color.fromARGB(255, 9, 9, 13),
//                 //         brightness: Brightness.dark,
//                 //         dynamicSchemeVariant: DynamicSchemeVariant.fruitSalad,
//                 //       ),
//                 //     ),
//                 //   ]
//                 //       .map((x) => _ReaderColorSchemeOption(
//                 //             readerColorScheme: x,
//                 //             selected: false,
//                 //             onTap: () => _selectReaderColorScheme(x),
//                 //           ))
//                 //       .toList(),
//                 // ),
//                 const Spacer(),
//                 Align(
//                   alignment: Alignment.bottomRight,
//                   child: Padding(
//                     padding: const EdgeInsets.only(right: 8.0),
//                     child: FilledButton.tonalIcon(
//                       onPressed: () => _openAllSettings(context),
//                       icon: Icon(Icons.chevron_right),
//                       iconAlignment: IconAlignment.end,
//                       label: Text('More Settings'),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(height: 12.0),
//               ],
//             ),
//             ListView(
//               children: [
//                 Align(
//                   alignment: Alignment.topLeft,
//                   child: IconButton(
//                     icon: Icon(Icons.chevron_left),
//                     onPressed: () => _controller.animateTo(0),
//                   ),
//                 ),
//                 ...readerTextStyleOptions.map((x) {
//                   final style = x.fontFamily != null
//                       ? DefaultTextStyle.of(context).style.copyWith(
//                             fontFamily: x.fontFamily,
//                             wordSpacing: x.wordSpacing,
//                             height: x.height,
//                             fontSize: x.fontSize,
//                           )
//                       : DefaultTextStyle.fallback().style;

//                   return _FontListTile(
//                     onTap: () => _setReaderTextStyle(ref, x),
//                     title: x.name,
//                     textStyle: style,
//                   );
//                 }),
//               ],
//             )
//           ],
//         );
//       },
//     );
//   }
// }

// class _FontListTile extends StatelessWidget {
//   final String title;
//   final TextStyle? textStyle;
//   final VoidCallback onTap;

//   const _FontListTile({
//     this.textStyle,
//     required this.title,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       title: Text(
//         title,
//       ),
//       titleTextStyle: DefaultTextStyle.of(context)
//           .style
//           .copyWith(fontWeight: FontWeight.w800),
//       subtitleTextStyle: textStyle,
//       subtitle: Text('The quick brown fox jumps over the lazy dog'),
//       onTap: onTap,
//     );
//   }
// }

// class _FontScaleControl extends StatelessWidget {
//   final VoidCallback? scaleUp;
//   final VoidCallback? scaleDown;

//   const _FontScaleControl({
//     required this.scaleUp,
//     required this.scaleDown,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 12.0),
//       child: Row(
//         children: [
//           Expanded(
//             child: FilledButton.tonal(
//               style: FilledButton.styleFrom(
//                 shape: _firstButtonShape,
//               ),
//               onPressed: scaleDown,
//               child: const Icon(Icons.text_decrease),
//             ),
//           ),
//           const SizedBox(width: 2),
//           Expanded(
//             child: FilledButton.tonal(
//               style: FilledButton.styleFrom(
//                 padding: EdgeInsets.zero,
//                 shape: _endButtonShape,
//               ),
//               onPressed: scaleUp,
//               child: const Icon(Icons.text_increase),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// OutlinedBorder get _firstButtonShape => const RoundedRectangleBorder(
//       borderRadius: BorderRadius.only(
//         topLeft: Radius.circular(12),
//         bottomLeft: Radius.circular(12),
//       ),
//     );

// OutlinedBorder get _endButtonShape => const RoundedRectangleBorder(
//       borderRadius: BorderRadius.only(
//         topRight: Radius.circular(12),
//         bottomRight: Radius.circular(12),
//       ),
//     );

// // class _ReaderColorSchemeOption extends ConsumerWidget {
// //   final scheme.ReaderColorScheme readerColorScheme;
// //   final bool selected;
// //   final VoidCallback onTap;

// //   const _ReaderColorSchemeOption({
// //     required this.readerColorScheme,
// //     required this.selected,
// //     required this.onTap,
// //   });

// //   double get _borderWidth => selected ? 3 : 1;

// //   Color _borderColor(ThemeData themeData) {
// //     if (!selected) {
// //       return themeData.colorScheme.onSurface;
// //     }

// //     return themeData.colorScheme.primary;
// //   }

// //   @override
// //   Widget build(BuildContext context, WidgetRef ref) {
// //     final colorScheme = readerColorScheme.colorScheme;

// //     return GestureDetector(
// //       onTap: onTap,
// //       child: Column(
// //         children: [
// //           AnimatedContainer(
// //             duration: Duration(milliseconds: 150),
// //             decoration: BoxDecoration(
// //               shape: BoxShape.rectangle,
// //               borderRadius: BorderRadius.circular(4.0),
// //               color: colorScheme.surface,
// //               border: Border.all(
// //                 width: _borderWidth,
// //                 color: _borderColor(Theme.of(context)),
// //               ),
// //             ),
// //             height: 48,
// //             width: 48,
// //             child: Center(
// //               child: Text(
// //                 'Aa',
// //                 style: TextStyle(
// //                   color: colorScheme.brightness == Brightness.light
// //                       ? Colors.black
// //                       : Colors.white,
// //                   fontSize: 24,
// //                   fontWeight: FontWeight.w600,
// //                 ),
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
