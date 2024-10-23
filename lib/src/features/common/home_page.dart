import 'package:flutter/material.dart';

import 'shared/app_navigation_bar.dart';
import 'shared/my_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Events', style: Theme.of(context).textTheme.displaySmall),
          MyCard(
            image: Image.network(
              fit: BoxFit.cover,
              'https://placehold.co/600x400.png',
            ),
            title: Text('Back to School BBQ'),
            subtitle: Text('Wed, Sept 11 at 6PM'),
          ),
          MyCard(
            image: Image.network(
              fit: BoxFit.cover,
              'https://placehold.co/600x400.png',
            ),
            title: Text("Women's Brunch"),
            subtitle: Text('Sat, Sept 7 at 10AM'),
          ),
          Spacer(),
          AppNavigationBar(),
        ],
      ),
    );
  }
}
