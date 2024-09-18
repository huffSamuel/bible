import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../routes.dart';
import 'chapter_view.dart';
import 'reading_state_provider.dart';
import 'reading_theme_provider.dart';

const _fadeInDuration = Duration(milliseconds: 275);

class ReadingView extends StatelessWidget {
  final ScrollController controller;
  final VoidCallback onShowBottomSheet;

  const ReadingView(
      {super.key, required this.controller, required this.onShowBottomSheet});

  @override
  Widget build(BuildContext context) {
    return Consumer<ReadingStateProvider>(
      builder: (context, state, child) => CustomScrollView(
        controller: controller,
        slivers: [
          child!,
          SliverAnimatedOpacity(
            opacity: state.chapter == null ? 0 : 1,
            curve: Curves.easeIn,
            duration: _fadeInDuration,
            sliver: SliverToBoxAdapter(
              child: Align(
                alignment: Alignment.topCenter,
                child: state.header == null
                    ? Container()
                    : Consumer<ReadingThemeProvider>(
                        builder: (context, theme, _) => Text(
                          (state.header ?? '').trim(),
                          style: Theme.of(context).textTheme.displaySmall,
                        ),
                      ),
              ),
            ),
          ),
          SliverAnimatedOpacity(
            opacity: state.chapter == null ? 0 : 1,
            curve: Curves.easeIn,
            duration: _fadeInDuration,
            sliver: ChapterView(chapter: state.chapter),
          ),
        ],
      ),
      child: Consumer<ReadingThemeProvider>(
        builder: (context, theme, child) => SliverAppBar(
          forceMaterialTransparency: true,
          backgroundColor: Colors.transparent,
          systemOverlayStyle: theme.theme?.brightness == Brightness.dark
              ? SystemUiOverlayStyle.light
              : SystemUiOverlayStyle.dark,
          surfaceTintColor: null,
          snap: true,
          floating: true,
          leading: IconButton(
            icon: Icon(
              Icons.menu,
              color: theme.theme?.fontColor,
            ),
            onPressed: () {
              Navigator.of(context).pushNamed(
                BibleRoutes.tableOfContents,
              );
            },
          ),
          actions: [
            IconButton(
              onPressed: onShowBottomSheet,
              icon: Icon(
                Icons.text_fields_rounded,
                color: theme.theme?.fontColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
