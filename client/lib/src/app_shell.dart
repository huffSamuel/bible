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
  final Widget Function(ScrollController?) view;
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
    view: (_) => HomeView(),
  ),
  TabRoute(
    iconData: LineAwesomeIcons.bible_solid,
    title: 'Bible',
    view: (sc) => ReaderView(scrollController: sc),
    appThemeMode: AppThemeMode.reader,
  ),
  TabRoute(
    iconData: Icons.settings_outlined,
    title: 'Settings',
    view: (_) => SettingsView(),
  ),
];

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() {
    return _AppShellState();
  }
}

final maxHeight = 100.0;

class _AppShellState extends ConsumerState<AppShell>
    with TickerProviderStateMixin {
  late final TabController _tabController;
  late final ScrollController _readerScrollController;

  ScrollDirection? _lastStartedScrollDirection;
  double? _lastStartedScrollPosition;
  double? _effectiveHeight = maxHeight;
  late Animation<double> _animation;
  late AnimationController? _controller;
  ScrollPosition? _position;

  @override
  void initState() {
    _readerScrollController = ScrollController(onAttach: (sp) {
      _position = sp;
      _position!.isScrollingNotifier.addListener(_scrollPositionListener);
    }, onDetach: (sp) {
      _position?.isScrollingNotifier.removeListener(_scrollPositionListener);
      _position = null;
    });

    _controller =
        AnimationController(vsync: this, duration: Duration(milliseconds: 300));
    _animation = _controller!.drive(Tween<double>(begin: 80, end: 0));

    _tabController = TabController(
      length: _tabRoutes.length,
      initialIndex: 1,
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

  void _updateAnimation(double endValue) {
    final effectiveController = _controller ??
        AnimationController(vsync: this, duration: Duration(milliseconds: 300))
      ..addListener(() {
        _effectiveHeight = _animation.value;
        setState(() {});
      });

    _animation = effectiveController.drive(Tween<double>(
      begin: _effectiveHeight,
      end: endValue,
    ).chain(CurveTween(curve: Curves.easeInOut)));

    effectiveController.forward(from: 0);
  }

  void _maybeStartSnapAnimation(ScrollDirection direction) {
    _updateAnimation(direction == ScrollDirection.forward ? 80 : 0);
    _controller?.forward(from: 0);
  }

  void _maybeStopSnapAnimation(ScrollDirection direction) {
    _controller?.stop();
  }

  void _updateStartScrollDirection(ScrollDirection direction) {
    _lastStartedScrollDirection = direction;
  }

  void _updateLastScrollOffset(double offset) {
    _lastStartedScrollPosition = offset;
  }

  void _scrollPositionListener() {
    if (_position!.isScrollingNotifier.value) {
      _updateStartScrollDirection(_position!.userScrollDirection);
      _updateLastScrollOffset(_position!.pixels);
      _maybeStopSnapAnimation(_position!.userScrollDirection);
    } else {
      _maybeStartSnapAnimation(_position!.userScrollDirection);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BottomSheetHost(
      child: Scaffold(
        body: Container(
          color: Theme.of(context).colorScheme.surface,
          child: _tabRoutes[_tabController.index].view(_readerScrollController),
        ),
        bottomNavigationBar: _MyNavigationBar(
          currentIndex: _tabController.index,
          onTap: _changeTab,
          animationController: _controller,
          animation: _animation,
        ),
      ),
    );
  }
}

class _MyNavigationBar extends StatefulWidget {
  final int currentIndex;
  final void Function(int) onTap;
  final AnimationController? animationController;
  final Animation<double>? animation;

  const _MyNavigationBar({
    required this.currentIndex,
    required this.onTap,
    required this.animationController,
    required this.animation,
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
          AnimatedBuilder(
            animation: widget.animationController!,
            builder: (context, child) => SizedBox(
              height: widget.animation!.value,
              child: child,
            ),
            child: NavigationBar(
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
          ),
        ],
      ),
    );
  }
}
