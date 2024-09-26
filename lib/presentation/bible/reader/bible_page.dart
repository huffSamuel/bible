import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';

import '../nav_bar.dart';
import '../routes.dart';
import 'options/reader_bottom_sheet.dart';
import 'reader_view.dart';
import 'reading_state_provider.dart';
import 'reading_theme_provider.dart';

class BiblePage extends StatefulWidget {
  const BiblePage({super.key});

  @override
  State<BiblePage> createState() => _BiblePageState();
}

class _BiblePageState extends State<BiblePage> {
  late final ScrollController _scrollController;
  final _duration = const Duration(milliseconds: 200);

  bool _expanded = true;

  @override
  void initState() {
    _scrollController = ScrollController();
    super.initState();
  }

  @override
  void deactivate() {
    _scrollController.dispose();

    super.deactivate();
  }

  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => const ReaderBottomSheet(),
    );
  }

  bool _onNotification(UserScrollNotification not) {
    if (not.direction == ScrollDirection.reverse && _expanded) {
      setState(() {
        _expanded = false;
      });
    } else if (not.direction == ScrollDirection.forward && !_expanded) {
      setState(() {
        _expanded = true;
      });
    }

    return true;
  }

  double get _bottomContainerHeight => _expanded ? 108 : kToolbarHeight;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<UserScrollNotification>(
      onNotification: _onNotification,
      child: Consumer<ReadingThemeProvider>(
        builder: (innerContext, themeProvider, child) => Theme(
          data: ThemeData.from(
            colorScheme: themeProvider.colorScheme,
          ),
          child: Scaffold(
            body: Column(
              children: [
                AnimatedContainer(
                  duration: _duration,
                  constraints: BoxConstraints.tightFor(
                    height: MediaQuery.of(context).size.height -
                        _bottomContainerHeight,
                  ),
                  child: ReadingView(
                    controller: _scrollController,
                    onShowBottomSheet: () => _showBottomSheet(context),
                  ),
                ),
                AnimatedContainer(
                  decoration: BoxDecoration(
                    border: Border(
                      top: BorderSide(
                        color: Theme.of(context).focusColor,
                        width: 2,
                      ),
                    ),
                  ),
                  duration: _duration,
                  height: _bottomContainerHeight,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                child: Consumer<ReadingStateProvider>(
                                  builder: (innerContext, state, _) => Text(
                                    state.header ?? '',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge!
                                        .copyWith(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 16.0,
                                          color: Theme.of(innerContext)
                                              .colorScheme
                                              .onSurface,
                                        ),
                                  ),
                                ),
                                onPressed: () =>
                                    Navigator.of(context).pushNamed(
                                  BibleRoutes.tableOfContents,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8.0),
                            AnimatedContainer(
                              width: _expanded ? 85 : 0,
                              duration: _duration,
                              child: ElevatedButton(
                                child: Icon(
                                  Icons.text_fields,
                                  color:
                                      Theme.of(context).colorScheme.onSurface,
                                ),
                                onPressed: () => _showBottomSheet(context),
                              ),
                            ),
                          ],
                        ),
                      ),
                      AnimatedContainer(
                        height: _expanded ? 58 : 0,
                        duration: _duration,
                        child: MyBottomNavigationBar(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Consider putting this into a custom constrainedsliverlist widget
// that can coordinate the behavior between the header and the footer

// Sticky footer
// [ ] Collapses when scroll velocity is -(n) where n > x
// [ ] Expands with scroll when at max extent
// [ ] Snaps up when scrolling up (like floating app bar but in reverse)
//   [ ] Scrolls with viewport when scrolling up
// [ ] Flexible space (for the bottom navigation bar)
//
// Reference material:
// https://github.com/MayLau-CbL/sticky-footer-scrollview
// https://github.com/flutter/flutter/blob/master/packages/flutter/lib/src/material/app_bar.dart (sliverappbar)
