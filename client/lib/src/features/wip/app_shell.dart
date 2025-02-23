import 'package:bible/src/features/bible/reader2/presentation/bible_page.dart';
import 'package:flutter/material.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:provider/provider.dart';

import '../../common/common/shared/separated_row.dart';
import '../../common/presentation/bottom_sheet_host.dart';
import '../deprecated/reader/data/reader_state_provider.dart';
import '../select_book_chapter/presentation/select_book_chapter.dart';
import '../settings/presentation/settings_view.dart';
import '../theme/data/theme_provider.dart';
import '../theme/domain/scheme_mode.dart';
import 'home_view.dart';
import 'my_church.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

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
      BiblePage(),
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

  void _navigateToView(int index) {
    _changeTab(index);
  }

  void _changeTab(int index) {
    _tabController.animateTo(index);
    context.read<ThemeProvider>().setSchemeMode(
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
          children: _routes,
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
            secondChild: ReadingControlsView(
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
          BottomNavigationBar(
            currentIndex: currentIndex,
            onTap: onTap,
            elevation: 0,
            unselectedItemColor: Theme.of(context).colorScheme.onSurface,
            selectedItemColor: Theme.of(context).colorScheme.secondary,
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
        ],
      ),
    );
  }
}

class ReadingControlsView extends StatelessWidget {
  final Duration duration;
  final VoidCallback onScrollToTop;

  const ReadingControlsView({
    super.key,
    required this.duration,
    required this.onScrollToTop,
  });

  String _location(ReadingStateProvider p) {
    return 'BOOK';
  }

  VoidCallback? _next(ReadingStateProvider s) {
    return null;
  }

  VoidCallback? _previous(ReadingStateProvider s) {
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Consumer<ReadingStateProvider>(
      builder: (innerContext, state, _) => SeparatedBuilder(
        builder: (context, children) => Row(
          children: children,
        ),
        separatorBuilder: (_) => SizedBox(width: 8),
        children: [
          Expanded(
            child: TextButton(
              child: Text(
                _location(state),
                style: theme.textTheme.bodyLarge!.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 18.0,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              onPressed: () => showTableOfContents(context),
            ),
          ),
          IconButton(
            icon: const Icon(
              Icons.chevron_left_rounded,
            ),
            onPressed: _previous(state),
          ),
          IconButton(
            icon: const Icon(
              Icons.chevron_right_rounded,
            ),
            onPressed: _next(state),
          ),
        ],
      ),
    );
  }
}
