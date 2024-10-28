import 'package:bible/src/common/presentation/my_nav_bar.dart';
import 'package:bible/src/features/bible/bible_view.dart';
import 'package:bible/src/features/settings/presentation/settings_view.dart';
import 'package:bible/src/features/wip/home_view.dart';
import 'package:bible/src/features/wip/my_church.dart';
import 'package:flutter/material.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

class AppShell extends StatefulWidget {
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final ScrollController _childScrollController;
  late final List<Widget> _routes;

  @override
  void initState() {
    _childScrollController = ScrollController();
    _routes = [
      HomeView(),
      BibleView(
        controller: _childScrollController,
      ),
      MyChurchView(),
      SettingsView(),
    ];

    _tabController = TabController(
      length: _routes.length,
      initialIndex: 0,
      vsync: this,
    );

    super.initState();
  }

  void _display(int index) {
    _tabController.animateTo(index);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TabBarView(
        controller: _tabController,
        children: _routes,
      ),
      bottomNavigationBar: _MyNavigationBar(
        currentIndex: _tabController.index,
        onTap: _display,
      ),
    );
  }
}

class _MyNavigationBar extends StatelessWidget {
  final int currentIndex;
  final void Function(int) onTap;

  const _MyNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
              color: Theme.of(context).colorScheme.surfaceContainerHighest),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: onTap,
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
    );
  }
}
