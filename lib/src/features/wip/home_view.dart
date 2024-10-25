import 'package:flutter/material.dart';

import '../../common/presentation/card_container.dart';
import '../../common/presentation/my_nav_bar.dart';
import '../reading_plan/presentation/active_reading_plan_card.dart';
import '../reading_plan/presentation/advertise_reading_plan_card.dart';
import '../reading_streak/presentation/reading_streak_card.dart';
import '../verse_of_the_day/presentation/verse_of_the_day_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Salt + Light'),
        actions: [
          IconButton(
            icon: Icon(Icons.person_outline_rounded),
            onPressed: () {},
          ),
        ],
      ),
      body: CardContainer(
        children: [
          VerseOfTheDayCard(),
          ReadingStreakCard(),
          ActiveReadingPlanCard(),
          AdvertiseReadingPlanCard(),
        ],
      ),
      bottomNavigationBar: MyNavBar(
        currentIndex: 0
      ),
    );
  }
}
