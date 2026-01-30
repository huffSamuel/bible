import 'package:flutter/material.dart';

import '../../core/extensions/build_context_extension.dart';
import 'nearby_churches/presentation/nearby_church_card.dart';

class MyChurchView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          const SizedBox(height: 12.0),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'MyChurch',
              style: context.textTheme.headlineLarge,
            ),
          ),
          NearbyChurchView()
        ],
      ),
    );
  }
}
