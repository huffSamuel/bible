import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import 'common/presentation/bottom_sheet_host.dart';
import 'features/core/data/app_theme.dart';
import 'features/core/domain/theme_mode.dart';
import 'features/core/presentation/settings_view.dart';
import 'features/home/presentation/home_view.dart';
import 'features/reader/data/providers/current_chapter.dart';
import 'features/reader/presentation/reader_controls_bar.dart';
import 'features/reader/presentation/reader_navigation_dialog.dart';
import 'features/reader/presentation/reader_view.dart';

class TabRoute {
  final Widget view;
  final IconData iconData;
  final String title;
  final AppThemeMode appThemeMode;

  TabRoute({
    required this.view,
    required this.iconData,
    required this.title,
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
    with TickerProviderStateMixin {
  late final TabController _tabController;
  late final List<ScrollController> _scrollControllers;
  late final AnimationController _controller;

  ScrollDirection? _lastStartedScrollDirection;
  double? _effectiveScrollOffset = 0;

  @override
  void initState() {
    _scrollControllers = _tabRoutes.map((x) => ScrollController()).toList();

    _controller =
        AnimationController(vsync: this, duration: Duration(milliseconds: 200))
        ..addListener(() {

        });
      _updateAnimation(Duration(milliseconds: 200), 0, Curves.easeIn);

    _tabController = TabController(
      length: _tabRoutes.length,
      initialIndex: 0,
      vsync: this,
    );

    super.initState();
  }

  Future<void> _changeTab(int index) async {
    if (index == 1 && ref.read(currentChapterProvider) == null) {
      final allowNavigation = await showReaderNavigationDialog(context);

      if (allowNavigation != true) {
        return;
      }
    }

    _tabController.animateTo(index);

    ref
        .read(effectiveAppThemeModeProvider.notifier)
        .set(_tabRoutes[index].appThemeMode);

    setState(() {});
  }

  void maybeStartSnapAnimation(ScrollDirection direction) {
    if (direction == ScrollDirection.forward &&
        _effectiveScrollOffset! <= 0.0) {
      return;
    }

    if (direction == ScrollDirection.reverse &&
        _effectiveScrollOffset! >= 80.0) {
      return;
    }

    _updateAnimation(
      Duration(milliseconds: 200),
      direction == ScrollDirection.forward ? 0.0 : 80.0,
      Curves.easeIn,
    );
    _controller?.forward(from: 0.0);
  }

  void maybeStopSnapAnimation(ScrollDirection direction) {}

  void updateScrollStartDirection(ScrollDirection direction) {
    _lastStartedScrollDirection = direction;
  }

  void _updateAnimation(Duration duration, double endValue, Curve curve) {}

  bool _onScrollNotification(ScrollNotification notification) {
    if (_tabController.index != 1) {
      return true;
    }

    switch (notification) {
      case UserScrollNotification usn:
        if (usn.direction == ScrollDirection.idle) {
          maybeStopSnapAnimation(usn.direction);
        } else {
          updateScrollStartDirection(usn.direction);
          maybeStartSnapAnimation(usn.direction);
        }
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    return BottomSheetHost(
      child: Scaffold(
        body: Container(
          color: Theme.of(context).colorScheme.surface,
          child: NotificationListener<ScrollNotification>(
            child: _tabRoutes[_tabController.index].view,
            onNotification: _onScrollNotification,
          ),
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
          NavigationBar(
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
          ),
        ],
      ),
    );
  }
}
