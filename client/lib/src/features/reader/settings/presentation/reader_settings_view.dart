import '../../../../common/ioc.dart';
import 'keep_screen_on_view.dart';
import '../../../settings/data/settings_service.dart';
import 'package:flutter/material.dart';

import 'hide_on_scroll_view.dart';

class ReaderSettingsView extends StatelessWidget {
  final _s = ioc<SettingsService>();

  ReaderSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Reader Settings')),
      body: ListView(
        children: [
          ListTile(
            title: Text('Hide navigation'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (c) => HideOnScrollSettingView(),
                ),
              );
            },
          ),
          ListTile(
            title: Text('Disable screen timeout'),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (c) => DisableScreenTimeoutSettingView(),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
