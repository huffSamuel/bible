// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:line_awesome_flutter/line_awesome_flutter.dart';

// import '../../../common/utils/enums.dart';
// import '../../core/data/app_theme.dart';
// import '../../reader/settings/presentation/reader_settings_view.dart';
// import 'dark_mode_settings_view.dart';

// class SettingsView extends StatelessWidget {
//   const SettingsView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return CustomScrollView(
//       slivers: [
//         SliverAppBar(title: Text('Settings')),
//         SliverList.list(
//           children: [
//             ListTile(
//               leading: CircleAvatar(
//                 child: Icon(Icons.display_settings_outlined),
//               ),
//               title: Text(
//                 'Display',
//                 style: Theme.of(context).textTheme.titleMedium,
//               ),
//               onTap: () => Navigator.of(context).push(
//                 MaterialPageRoute(
//                   builder: (c) => DisplaySettingsView(),
//                 ),
//               ),
//             ),
//             ListTile(
//               leading: CircleAvatar(
//                 child: Icon(LineAwesomeIcons.book_solid),
//               ),
//               title: Text('Reader'),
//               onTap: () => Navigator.of(context).push(
//                 MaterialPageRoute(
//                   builder: (c) => ReaderSettingsView(),
//                 ),
//               ),
//             )
//           ],
//         )
//       ],
//     );
//   }
// }

// class DisplaySettingsView extends ConsumerWidget {
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final mode = ref.watch(effectiveThemeModeProvider);

//     return Scaffold(
//       appBar: AppBar(title: Text('Display')),
//       body: ListView(
//         children: [
//           ListTile(
//             title: Text('Theme Mode'),
//             subtitle: Text(prettifyEnumName(mode.name)),
//             onTap: () => Navigator.of(context).push(
//               MaterialPageRoute(
//                 builder: (context) => DarkModeSettingsView(),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
