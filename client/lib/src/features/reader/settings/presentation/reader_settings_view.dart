import 'package:flutter/material.dart';

import 'hide_on_scroll_view.dart';

class ReaderSettingsView extends StatelessWidget {
  const ReaderSettingsView({super.key});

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
        ],
      ),
    );
  }
}
