import 'package:flutter/material.dart';

import 'widgets/placeholder_scrollable.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: Text('Salt + Light'),
          // TODO: Account Circle to view the user
        ),
        PlaceholderScrollable()
      ],
    );
  }
}