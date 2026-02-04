import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(title: Text('Settings'), centerTitle: true),
        SliverList.list(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 16),
              child: Text(
                'Display',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
            ),
            ListTile(title: Text('Theme'), subtitle: Text('System default')),
            Padding(
              padding: EdgeInsets.only(left: 16),
              child: Text(
                'Reader',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
              ),
            ),
            ListTile(title: Text('Font')),
            SwitchListTile(
              title: Text('Red letters'),
              subtitle: Text('Not available for all versions'),
              value: true,
              onChanged: (_) => {},
            ),
            ListTile(title: Text('Manage downloads')),
          ],
        ),
      ],
    );
  }
}
