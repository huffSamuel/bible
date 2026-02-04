// import 'package:flutter/material.dart';

// import '../../../../common/ioc.dart';
// import '../../../../core/extensions/navigator_extension.dart';
// import '../../../settings/data/settings_service.dart';
// import 'hide_on_scroll_view.dart';
// import 'keep_screen_on_view.dart';
// import 'manage_offline_versions.dart';

// class ReaderSettingsView extends StatelessWidget {
//   final _settings = ioc<SettingsService>();

//   ReaderSettingsView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final redLetters = _settings.get(Settings.redLetters);

//     return Scaffold(
//       appBar: AppBar(title: Text('Reader Settings')),
//       body: ListView(
//         children: [
//           ListTile(
//             title: Text('Hide navigation bar'),
//             onTap: () {
//               Navigator.of(context).pushView(
//                 HideOnScrollSettingView(),
//               );
//             },
//           ),
//           ListTile(
//             title: Text('Disable screen timeout'),
//             onTap: () {
//               Navigator.of(context).pushView(
//                 DisableScreenTimeoutSettingView(),
//               );
//             },
//           ),
//           StreamBuilder(
//             stream: redLetters.enabled$,
//             builder: (context, snapshot) => SwitchListTile(
//               value: snapshot.data == true,
//               onChanged: (v) => redLetters.set(v),
//               title: Text('Red letters'),
//               subtitle: Text('Show the words of Jesus in red'),
//             ),
//           ),
//           Divider(),
//           ListTile(
//             title: Text('Manage downloads'),
//             onTap: () => Navigator.of(context).pushView(ManageDownloadsView()),
//           ),
//         ],
//       ),
//     );
//   }
// }
