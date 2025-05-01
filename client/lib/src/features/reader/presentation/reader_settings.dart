import 'package:bible/src/common/ioc.dart';
import 'package:bible/src/features/core/data/feature_service.dart';
import 'package:flutter/material.dart';

class ReaderSettingsView extends StatelessWidget {
  final FeatureService _featureService = ioc();

  @override
  Widget build(BuildContext context) {
    final hideOnScroll =
        _featureService.get(FeatureFlags.hideNavigationOnReaderScroll.name);

    return Scaffold(
      appBar: AppBar(title: Text('Reader Settings')),
      body: ListView(
        children: [
          StreamBuilder<bool>(
            stream: hideOnScroll.enabled$,
            builder: (context, snapshot) => SwitchListTile(
              title: Text('Hide navigation on scroll'),
              subtitle:
                  Text('Collapse the navigation menu when scrolling down'),
              value: snapshot.data ?? false,
              onChanged: hideOnScroll.set,
            ),
          ),
        ],
      ),
    );
  }
}
