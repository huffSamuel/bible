import 'package:flutter/material.dart';

import '../../reading_streak/presentation/reading_streak_list_tile.dart';
import '../../verse_of_the_day/presentation/verse_of_the_day_card.dart';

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
        SliverToBoxAdapter(child: ReadingStreakListTile()),
        SliverToBoxAdapter(child: VerseOfTheDayCard())
      ],
    );
  }
}
