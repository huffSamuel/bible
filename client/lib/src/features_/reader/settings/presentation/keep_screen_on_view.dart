// import 'package:flutter/material.dart';

// import '../../../../common/ioc.dart';
// import '../../../../common/presentation/setting_list_tile.dart';
// import '../../../settings/data/observable_setting.dart';
// import '../../../settings/data/settings_service.dart';

// class DisableScreenTimeoutSettingView extends StatefulWidget {
//   const DisableScreenTimeoutSettingView({super.key});

//   @override
//   State<DisableScreenTimeoutSettingView> createState() =>
//       _DisableScreenTimeoutSettingViewState();
// }

// class _DisableScreenTimeoutSettingViewState extends State<DisableScreenTimeoutSettingView> {
//   late ObservableSetting _keepScreenOn;

//   @override
//   void initState() {
//     _keepScreenOn = ioc<SettingsService>().get(
//       Settings.readerWakelock,
//     );

//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: CustomScrollView(
//         slivers: [
//           SliverAppBar.large(title: Text('Disable Screen Timeout')),
//           SliverPadding(
//             padding: const EdgeInsets.symmetric(horizontal: 16.0),
//             sliver: SliverList.list(
//               children: [
//                 Text(
//                     'Keeps the screen on while you are reading. This will consume more battery.'),
//                 const SizedBox(height: 8.0),
//                 StreamBuilder(
//                   stream: _keepScreenOn.enabled$,
//                   builder: (context, snapshot) =>
//                       SwitchSettingListTile.highlighted(
//                     title: Text('Disable Screen Timeout'),
//                     value: snapshot.data == true,
//                     onChanged: _keepScreenOn.set,
//                   ),
//                 ),
//               ],
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
