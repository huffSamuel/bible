import 'package:flutter/material.dart';

import '../../common/presentation/card_container.dart';
import 'reading_plan/presentation/active_reading_plan_card.dart';
import 'reading_plan/presentation/advertise_reading_plan_card.dart';
import 'reading_streak/presentation/reading_streak_card.dart';
import 'verse_of_the_day/presentation/verse_of_the_day_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          title: Text('Salt + Light'),
          actions: [
            IconButton(
              icon: Icon(Icons.account_circle_outlined),
              onPressed: () {},
            )
          ],
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 8.0),
          sliver: SliverList(
            delegate: SliverChildListDelegate(
              List.generate(100, (x) => ListTile(title: Text(x.toString())))
                  .toList(),
            ),
          ),
        ),
      ],
    );
  }
}
