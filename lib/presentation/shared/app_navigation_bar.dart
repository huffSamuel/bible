import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../bible/reader/bible_page.dart';
import '../home_page.dart';
import 'app_state_provider.dart';

class AppNavigationBar extends StatelessWidget {
  const AppNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    final _routes = [
      BiblePage(),
      HomePage(),
      Container(
        child: AppNavigationBar(),
      )
    ];

    return Hero(
      tag: 'bottom_navigation_bar',
      child: BottomNavigationBar(
        currentIndex: context.watch<AppStateProvider>().tab,
        onTap: (i) {
          context.read<AppStateProvider>().selectTab(i);

          Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => _routes[i]));
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_outlined),
            label: 'Bible',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          )
        ],
      ),
    );
  }
}
