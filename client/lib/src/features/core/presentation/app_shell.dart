import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';

import '../../../common/ioc.dart';
import '../../../common/presentation/bottom_sheet_host.dart';
import '../../home/presentation/home_view.dart';
import '../../reader/data/providers/current_chapter.dart';
import '../../reader/presentation/reader_controls_bar.dart';
import '../../reader/presentation/reader_navigation_dialog.dart';
import '../../reader/presentation/reader_view.dart';
import '../../reader/utils/tab_control.dart';
import '../../settings/data/settings_service.dart';
import '../../settings/presentation/settings_view.dart';
import '../data/tab_route.dart';
import '../domain/theme_mode.dart';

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
    onActivated: (context) {},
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
  final SettingsService _featureService = ioc();

  late final TabController _tabController;
  late final ScrollController _readerScrollController;

  double? _effectiveHeight = maxHeight;
  late Animation<double> _animation;
  late AnimationController? _controller;
  ScrollPosition? _position;

  @override
  void initState() {
    _readerScrollController =
        ScrollController(onAttach: _onScrollAttach, onDetach: _onScrollDetach);

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 300),
    );

    _animation = _controller!.drive(
      Tween<double>(begin: 80, end: 0),
    );

    _tabController = TabController(
      length: _tabRoutes.length,
      initialIndex: 0,
      vsync: this,
    );

    super.initState();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _readerScrollController.dispose();
    _controller?.dispose();
    _position?.dispose();

    super.dispose();
  }

  void _onScrollAttach(ScrollPosition position) {
    _position = position;
    _position!.isScrollingNotifier.addListener(_scrollPositionListener);
  }

  void _onScrollDetach(ScrollPosition position) {
    _position?.isScrollingNotifier.removeListener(_scrollPositionListener);
    _position = null;
  }

  Future<void> _changeTab(int index) async {
    final previousIndex = _tabController.index;

    if (index == 1 && ref.read(currentChapterProvider) == null) {
      final allowNavigation = await showReaderNavigationDialog(context);

      if (allowNavigation != true) {
        return;
      }
    }

    _tabController.animateTo(index);

    if (index == 1) {
      activateReader(context, ref);
    } else if (previousIndex == 1) {
      deactivateReader(context, ref);
    }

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

  void _scrollPositionListener() {
    if (_position!.isScrollingNotifier.value) {
      _maybeStopSnapAnimation(_position!.userScrollDirection);
    } else {
      _maybeStartSnapAnimation(_position!.userScrollDirection);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _tabController.index == 0,
      onPopInvokedWithResult: (didPop, _) {
        _changeTab(0);
      },
      child: BottomSheetHost(
        child: Scaffold(
          body: Container(
            color: Theme.of(context).colorScheme.surface,
            child:
                _tabRoutes[_tabController.index].view(_readerScrollController),
          ),
          bottomNavigationBar: _MyNavigationBar(
            hideOnScroll:
                _featureService.get(Settings.hideNavigationOnScroll).enabled$,
            currentIndex: _tabController.index,
            onTap: _changeTab,
            animationController: _controller,
            animation: _animation,
          ),
        ),
      ),
    );
  }
}

class _MyNavigationBar extends StatelessWidget {
  final int currentIndex;
  final void Function(int) onTap;
  final AnimationController? animationController;
  final Animation<double>? animation;
  final Stream<bool> hideOnScroll;

  const _MyNavigationBar({
    required this.currentIndex,
    required this.onTap,
    required this.animationController,
    required this.animation,
    required this.hideOnScroll,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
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
            StreamBuilder(
              stream: hideOnScroll,
              builder: (context, snapshot) {
                Widget navbar = NavigationBar(
                  selectedIndex: currentIndex,
                  onDestinationSelected: onTap,
                  elevation: 0,
                  backgroundColor: Theme.of(context).colorScheme.surface,
                  destinations: _tabRoutes
                      .map((x) => NavigationDestination(
                            icon: Icon(x.iconData),
                            label: x.title,
                          ))
                      .toList(),
                );

                if (snapshot.data == true) {
                  navbar = AnimatedBuilder(
                    animation: animationController!,
                    builder: (context, child) => Opacity(
                      opacity: animation!.value == 0 ? 0 : 1,
                      child: SizedBox(
                        height: animation!.value,
                        child: child,
                      ),
                    ),
                    child: navbar,
                  );
                }

                return navbar;
              },
            ),
          ],
        ),
      ),
    );
  }
}
