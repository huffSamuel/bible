import 'package:bible/src/extensions/navigator_extension.dart';
import 'package:bible/src/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

class MyNavBar extends StatefulWidget {
  final int currentIndex;

  const MyNavBar({super.key, required this.currentIndex});

  @override
  State<MyNavBar> createState() => _MyNavBarState();
}

class _MyNavBarState extends State<MyNavBar> {
  final _routes = [Routes.home, Routes.bible, Routes.church, Routes.settings];

  void setIndex(int i) {
    if (i == widget.currentIndex) {
      return;
    }

    try {
      Navigator.of(context).pushReplacementNamed(_routes[i]);
    } on Error {
      Navigator.of(context).parent?.pushReplacementNamed(_routes[i]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: 'my_nav_bar',
      child: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
                color: Theme.of(context).colorScheme.surfaceContainerHighest),
          ),
        ),
        child: BottomNavigationBar(
          currentIndex: widget.currentIndex,
          onTap: setIndex,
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
