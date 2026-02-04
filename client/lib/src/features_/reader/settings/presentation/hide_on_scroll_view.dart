// import 'package:flutter/material.dart';

// import '../../../../common/ioc.dart';
// import '../../../../common/presentation/setting_list_tile.dart';
// import '../../../settings/data/observable_setting.dart';
// import '../../../settings/data/settings_service.dart';

// class HideOnScrollSettingView extends StatefulWidget {
//   const HideOnScrollSettingView({super.key});

//   @override
//   State<HideOnScrollSettingView> createState() =>
//       _HideOnScrollSettingViewState();
// }

// class _HideOnScrollSettingViewState extends State<HideOnScrollSettingView> {
//   late ObservableSetting _hideOnScroll;

//   @override
//   void initState() {
//     _hideOnScroll = ioc<SettingsService>().get(
//       Settings.hideNavigationOnScroll,
//     );

//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: CustomScrollView(
//         slivers: [
//           SliverAppBar.large(title: Text('Hide Navigation Bar')),
//           SliverPadding(
//             padding: const EdgeInsets.symmetric(
//               horizontal: 16.0,
//             ),
//             sliver: SliverList.list(
//               children: [
//                 SizedBox(
//                   width: double.infinity,
//                   height: 350,
//                   child: Placeholder(),
//                 ),
//                 const SizedBox(height: 8.0),
//                 StreamBuilder<bool>(
//                   stream: _hideOnScroll.enabled$,
//                   builder: (context, snapshot) =>
//                       SwitchSettingListTile.highlighted(
//                     title: Text('Hide navigation bar on scroll'),
//                     value: snapshot.data ?? false,
//                     onChanged: _hideOnScroll.set,
//                   ),
//                 ),
//                 const SizedBox(height: 8.0),
//                 Text(
//                   'Hides the bottom navigation bar when reading to make more text visible. Scrolling up will make the navigation bar reappear.',
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
