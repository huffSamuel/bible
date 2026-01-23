import 'package:flutter/material.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: Text('Salt + Light'),
          actions: [
            // IconButton(
            //   icon: Icon(Icons.account_circle_outlined),
            //   onPressed: () {
            //     showComingSoon(context);
            //   },
            // )
          ],
        ),
        SliverToBoxAdapter(child: Text('Coming soon!'))
        // SliverToBoxAdapter(child: ReadingStreakListTile()),
        // SliverToBoxAdapter(child: VerseOfTheDayCard())
      ],
    );
  }
}
