import 'package:bible/presentation/bible/reader/chapters_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'chapter_view.dart';
import 'options/reader_theme.dart';
import 'reading_state_provider.dart';

const _fadeInDuration = Duration(milliseconds: 275);

class ReadingView extends StatelessWidget {
  final ScrollController controller;
  final VoidCallback onShowBottomSheet;

  const ReadingView({
    super.key,
    required this.controller,
    required this.onShowBottomSheet,
  });

  @override
  Widget build(BuildContext context) {
    return ReaderTextTheme(
      child: Consumer<ReadingStateProvider>(
        builder: (innerContext, state, _) => CustomScrollView(
          controller: controller,
          slivers: [
            SliverToBoxAdapter(
              child: SizedBox(
                height: MediaQuery.viewPaddingOf(innerContext).top,
              ),
            ),
            SliverAnimatedOpacity(
              opacity: state.chapters == null ? 0 : 1,
              curve: Curves.easeIn,
              duration: _fadeInDuration,
              sliver: ChaptersView(
                book: state.header ?? '',
                chapters: state.chapters ?? [],
              ),
              // sliver: ChapterView(
              //   book: state.header ?? '',
              //   chapter: state.chapters?[state.chapterIndex],
              // ),
            )
          ],
        ),
      ),
    );
  }
}
