import 'package:bible/src/features/reader/presentation/reader_controls_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import 'common/presentation/bottom_sheet_host.dart';
import 'features/core/presentation/settings_view.dart';
import 'features/reader/data/current_book.dart';
import 'features/reader/data/current_chapter.dart';
import 'features/reader/presentation/reader_navigation_dialog.dart';
import 'features/reader/presentation/reader_view.dart';
import 'features/wip/bible/reading_controls.dart';
import 'features/wip/home_view.dart';
import 'features/wip/theme/data/theme_provider.dart';
import 'features/wip/theme/domain/scheme_mode.dart';

typedef Predicate<TIn, TOut> = TOut Function(TIn);

class TabRoute {
  final Widget view;
  final IconData iconData;
  final String title;
  final Predicate<WidgetRef, bool>? predicate;

  TabRoute({
    required this.view,
    required this.iconData,
    required this.title,
    this.predicate,
  });
}

final _tabRoutes = [
  TabRoute(
    iconData: LineAwesomeIcons.home_solid,
    title: 'Home',
    view: HomeView(),
  ),
  TabRoute(
    iconData: LineAwesomeIcons.bible_solid,
    title: 'Bible',
    view: ReaderView(),
    predicate: (WidgetRef ref) => ref.read(currentChapterProvider) == null || ref.read(currentBookProvider) == null,
  ),
  TabRoute(
    iconData: Icons.settings_outlined,
    title: 'Settings',
    view: SettingsView(),
  ),
];

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    return _AppShellState();
  }
}

class _AppShellState extends ConsumerState<AppShell>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  late final ScrollController _childScrollController;

  @override
  void initState() {
    _childScrollController = ScrollController();

    _tabController = TabController(
      length: _tabRoutes.length,
      initialIndex: 0,
      vsync: this,
    );

    super.initState();
  }

  Future<void> _navigateToView(int index) async {
    final predicate = _tabRoutes[index].predicate ?? (_) => false;

    if (predicate(ref)) {
      final navigate = (await showReaderNavigationDialog(context)) == true;
      
      if (!navigate) {
        return;
      }
    }

    _changeTab(index);
  }

  void _changeTab(int index) {
    _tabController.animateTo(index);

    ref.read(themeProvider).setSchemeMode(
          index == 1 ? SchemeMode.reader : SchemeMode.app,
        );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return BottomSheetHost(
      child: Scaffold(
        body: TabBarView(
          physics: const NeverScrollableScrollPhysics(),
          controller: _tabController,
          children: _tabRoutes.map((x) => x.view).toList(),
        ),
        bottomNavigationBar: _MyNavigationBar(
          currentIndex: _tabController.index,
          onTap: _navigateToView,
        ),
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
            color: Theme.of(context).colorScheme.surfaceContainerHighest,
          ),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedCrossFade(
            firstChild: SizedBox(height: 0),
            secondChild: ReaderControlsBar(
              duration: Duration.zero,
              onScrollToTop: () {},
            ),
            crossFadeState: currentIndex == 1
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstCurve: Curves.easeIn,
            secondCurve: Curves.easeIn,
            duration: Duration(milliseconds: 275),
            reverseDuration: Duration(milliseconds: 275),
          ),
          NavigationBar(
            selectedIndex: currentIndex,
            onDestinationSelected: onTap,
            elevation: 0,
            backgroundColor: Theme.of(context).colorScheme.surface,
            destinations: _tabRoutes.map((x) => NavigationDestination(
              icon: Icon(x.iconData),
              label: x.title,
            )).toList(),
            
          ),
        ],
      ),
    );
  }
}
