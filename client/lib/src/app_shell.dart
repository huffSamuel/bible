import 'dart:async';
import 'dart:ui';

import 'package:bible/src/common/common/callback.dart';
import 'package:bible/src/common/common/predicate.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import 'common/presentation/bottom_sheet_host.dart';
import 'features/core/data/app_theme.dart';
import 'features/core/domain/theme_mode.dart';
import 'features/core/presentation/settings_view.dart';
import 'features/reader/data/providers/current_book.dart';
import 'features/reader/data/providers/current_chapter.dart';
import 'features/reader/presentation/reader_controls_bar.dart';
import 'features/reader/presentation/reader_navigation_dialog.dart';
import 'features/reader/presentation/reader_view.dart';
import 'features/home/presentation/home_view.dart';

import 'dart:math' as math;

class TabRoute {
  final Widget view;
  final IconData iconData;
  final String title;
  final AppThemeMode appThemeMode;
  final Predicate2<BuildContext, WidgetRef, Future<bool>>? predicate;

  TabRoute({
    required this.view,
    required this.iconData,
    required this.title,
    this.predicate,
    this.appThemeMode = AppThemeMode.app,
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
      appThemeMode: AppThemeMode.reader,
      predicate: (BuildContext context, WidgetRef ref) async {
        final currentChapter = ref.read(currentChapterProvider);
        final currentBook = ref.read(currentBookProvider);

        if (currentChapter != null && currentBook != null) {
          return Future.value(true);
        }

        return (await showReaderNavigationDialog(context)) ?? false;
      }),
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

  @override
  void initState() {
    _tabController = TabController(
      length: _tabRoutes.length,
      initialIndex: 0,
      vsync: this,
    );

    super.initState();
  }

  void _changeTab(int index) {
    _tabController.animateTo(index);

    ref
        .read(effectiveAppThemeModeProvider.notifier)
        .set(_tabRoutes[index].appThemeMode);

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
          onTap: _changeTab,
        ),
      ),
    );
  }
}

class _MyNavigationBar extends StatefulWidget {
  final int currentIndex;
  final void Function(int) onTap;

  const _MyNavigationBar({
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<_MyNavigationBar> createState() => _MyNavigationBarState();
}

class _MyNavigationBarState extends State<_MyNavigationBar> {
  ScrollPosition? _position;

  @override
  void initState() {

    super.initState();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_position != null) {
      _position!.isScrollingNotifier.removeListener(_isScrollingListener);
    }

    _position = Scrollable.maybeOf(context)?.position;

    if (_position != null) {
      _position!.isScrollingNotifier.addListener(_isScrollingListener);
    }
  }

  @override
  void dispose() {
    if (_position != null) {
      _position!.isScrollingNotifier.removeListener(_isScrollingListener);
    }
    super.dispose();
  }

  void _isScrollingListener() {
    // final header = _headerRenderer();
    // is context.findAncestorRenderObjectOfType<RenderSliverFLoatingPersistentHeader>();
    if (_position!.isScrollingNotifier.value) {
      // header?.updateScrollStartDirection(_position!.userScrollDirection);
      // header?.maybeStopSnapAnimation(_position!.userScrollDirection);
    } else {
      // header?.maybeStartSnapAnimation(_position!.userScrollDirection);
    }
  }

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
            crossFadeState: widget.currentIndex == 1
                ? CrossFadeState.showSecond
                : CrossFadeState.showFirst,
            firstCurve: Curves.easeIn,
            secondCurve: Curves.easeIn,
            duration: Duration(milliseconds: 275),
            reverseDuration: Duration(milliseconds: 275),
          ),
          _NavigationBar(
            currentIndex: widget.currentIndex,
            onTap: widget.onTap,
          ),
        ],
      ),
    );
  }
}

class _NavigationBar extends StatefulWidget {
  final int currentIndex;
  final Callback<int> onTap;

  const _NavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  State<_NavigationBar> createState() => _NavigationBarState();
}

class _NavigationBarState extends State<_NavigationBar> {
  @override
  Widget build(BuildContext context) {
    // The navigation bar
    // This needs to animate down as the user scrolls down,
    // Up as the user scrolls up
    // Snap UP with the user stops and releases when scrolling and it isn't fully collapsed

    final navigationBar = NavigationBar(
      selectedIndex: widget.currentIndex,
      onDestinationSelected: widget.onTap,
      elevation: 0,
      backgroundColor: Theme.of(context).colorScheme.surface,
      destinations: _tabRoutes
          .map((x) => NavigationDestination(
                icon: Icon(x.iconData),
                label: x.title,
              ))
          .toList(),
    );

    return navigationBar;
  }
}
