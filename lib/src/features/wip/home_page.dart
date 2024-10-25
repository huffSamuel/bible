import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import '../reading_plan/presentation/active_reading_plan_card.dart';
import '../reading_streak/presentation/reading_streak_card.dart';
import '../verse_of_the_day/presentation/verse_of_the_day_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Salt + Light')),
      body: ListView(
        children: [
          ReadingStreakCard(),
          VerseOfTheDayCard(),
          ActiveReadingPlanCard(),
          // AppNavigationBar(),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(color: Theme.of(context).dividerColor),
          ),
        ),
        child: BottomNavigationBar(
          unselectedItemColor: Colors.black,
          selectedItemColor: Colors.black,
          type: BottomNavigationBarType.shifting,
          items: [
            BottomNavigationBarItem(
              icon: Icon(LineAwesomeIcons.home_solid),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(LineAwesomeIcons.bible_solid),
              label: 'Bible',
            ),
            BottomNavigationBarItem(
              icon: Icon(LineAwesomeIcons.church_solid),
              label: 'My Church',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
