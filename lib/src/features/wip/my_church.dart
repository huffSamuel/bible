import 'package:bible/src/common/presentation/my_nav_bar.dart';
import 'package:bible/src/features/nearby_churches/presentation/nearby_church_card.dart';
import 'package:flutter/material.dart';

class MyChurchView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          Text(
            'MyChurch',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          NearbyChurchView()
        ],
      ),
      bottomNavigationBar: MyNavBar(
        currentIndex: 2,
      ),
    );
  }
}
