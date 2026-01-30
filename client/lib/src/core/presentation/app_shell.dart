import 'package:flutter/material.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import '../../features/reader/presentation/reader_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import 'home_screen.dart';

class Routes {
  static const String home = '/';
  static const String reader = '/reader';
  static const String settings = '/settings';
}

Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
  final builder = switch (settings.name) {
    Routes.home => (c) => HomeScreen(),
    Routes.reader => (c) => ReaderScreen(),
    Routes.settings => (c) => SettingsScreen(),
    _ => (c) =>
        ErrorWidget.withDetails(message: 'Implement route: ${settings.name}')
  };

  return MaterialPageRoute(builder: builder);
}

class _Route {
  final String label;
  final String route;
  final IconData icon;

  _Route({
    required this.label,
    required this.route,
    required this.icon,
  });
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  final _routes = [
    _Route(
      route: Routes.home,
      label: 'Home',
      icon: LineAwesomeIcons.home_solid,
    ),
    _Route(
        route: Routes.reader,
        label: 'Bible',
        icon: LineAwesomeIcons.bible_solid),
    _Route(
        route: Routes.settings,
        label: 'Settings',
        icon: Icons.settings_outlined),
  ];

  int _currentIndex = 0;
  final _navigatorKey = GlobalKey<NavigatorState>();

  void _changeIndex(int index) {
    setState(() {
      _currentIndex = index;
      _navigatorKey.currentState?.pushReplacementNamed(_routes[index].route);
    });
  }

  bool _canPop() => _currentIndex == 0;

  BottomNavigationBarItem _routeToNavItem(_Route route) =>
      BottomNavigationBarItem(icon: Icon(route.icon), label: route.label);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _canPop(),
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) {
          _changeIndex(0);
        }
      },
      child: Scaffold(
        body: Navigator(
          key: _navigatorKey,
          initialRoute: Routes.home,
          onGenerateRoute: _onGenerateRoute,
        ),
        bottomNavigationBar: BottomNavigationBar(
            currentIndex: _currentIndex,
            elevation: 0,
            backgroundColor: Theme.of(context).colorScheme.surface,
            selectedItemColor: Colors.black,
            onTap: _changeIndex,
            items: [..._routes.map(_routeToNavItem)]),
      ),
    );
  }
}