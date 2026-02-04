import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/reader/presentation/widgets/reader_navigation_bar.dart';
import '../../features/reader/reader.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../common/providers/current_chapter.dart';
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
    _ => (c) => ErrorWidget.withDetails(
      message: 'Implement route: ${settings.name}',
    ),
  };

  return MaterialPageRoute(builder: builder);
}

class _Route {
  final String label;
  final String route;
  final IconData icon;

  _Route({required this.label, required this.route, required this.icon});
}

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  final _routes = [
    _Route(route: Routes.home, label: 'Home', icon: Icons.home_outlined),
    _Route(
      route: Routes.reader,
      label: 'Bible',
      // icon: LineAwesomeIcons.bible_solid,
      icon: Icons.chrome_reader_mode_outlined,
    ),
    _Route(
      route: Routes.settings,
      label: 'Settings',
      icon: Icons.settings_outlined,
    ),
  ];

  int _currentIndex = 0;
  final _navigatorKey = GlobalKey<NavigatorState>();

  Future<void> _changeIndex(int index) async {
    if (_currentIndex == index) {
      return;
    }

    if (index == 1 && ref.read(currentChapterIndexProvider).value == null) {
      final changeIndex = await Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (c) => SelectLocationScreen()));

      if (changeIndex == null || !changeIndex) {
        return;
      }
    }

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
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              color: const Color.fromARGB(255, 201, 200, 200),
              width: double.infinity,
              height: 1,
            ),
            AnimatedSize(
              duration: Duration(milliseconds: 300),
              child: Container(
                height: _currentIndex == 1 ? null : 0,
                child: ReaderNavigationBar(),
              ),
            ),
            Theme(
              data: Theme.of(context).copyWith(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
              ),
              child: BottomNavigationBar(
                useLegacyColorScheme: false,
                currentIndex: _currentIndex,
                elevation: 0,
                backgroundColor: Theme.of(context).colorScheme.surface,
                selectedItemColor: const Color.fromARGB(255, 21, 96, 157),
                onTap: _changeIndex,
                items: [..._routes.map(_routeToNavItem)],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
