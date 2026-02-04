// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../../../common/presentation/setting_list_tile.dart';
// import '../../core/data/app_theme.dart';

// class DarkModeSettingsView extends ConsumerWidget {
//   const DarkModeSettingsView({super.key});

//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final themeProvider = ref.watch(effectiveThemeModeProvider);

//     return Scaffold(
//       body: CustomScrollView(
//         slivers: [
//           SliverAppBar.large(title: Text('Dark Theme')),
//           SliverPadding(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 16.0,
//             ),
//             sliver: SliverList.list(
//               children: [
//                 Text(
//                     'Dark theme uses black backgrounds to keep your battery alive longer and reduce eye strain in low light situations.'),
//                 const SizedBox(height: 8.0),
//                 SwitchSettingListTile.highlighted(
//                   title: Text('Use Dark Theme'),
//                   value: themeProvider == ThemeMode.dark,
//                   onChanged: (v) {
//                     final themeMode = v ? ThemeMode.dark : ThemeMode.light;
//                     ref
//                         .read(effectiveThemeModeProvider.notifier)
//                         .set(themeMode);
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
