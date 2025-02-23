import 'package:flutter/material.dart';

class SettingsView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        ListTile(
          leading: CircleAvatar(child: Icon(Icons.book), backgroundColor: Colors.orange,),
          title: Text('Reader'),
        )
      ],
    );
  }
}
