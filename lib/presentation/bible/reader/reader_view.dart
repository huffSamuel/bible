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
              opacity: state.chapter == null ? 0 : 1,
              duration: _fadeInDuration,
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => switch (index) {
                    0 => Center(
                        child: _BookHeading(
                          label: state.header ?? '',
                        ),
                      ),
                    _ => Center(
                        child: _ChapterHeading(
                          label: state.chapter?.number ?? '',
                        ),
                      ),
                  },
                  childCount: 2,
                ),
              ),
            ),
            SliverAnimatedOpacity(
              opacity: state.chapter == null ? 0 : 1,
              curve: Curves.easeIn,
              duration: _fadeInDuration,
              sliver: ChapterView(chapter: state.chapter),
            )
          ],
        ),
      ),
    );
  }
}

class _BookHeading extends StatelessWidget {
  final String label;

  const _BookHeading({super.key, required this.label});

  @override
  Widget build(BuildContext context) => Text(
        label.trim(),
        style: Theme.of(context).textTheme.titleLarge!.copyWith(
              fontFamily: DefaultTextStyle.of(context).style.fontFamily,
              color: const Color.fromARGB(255, 104, 103, 103),
              fontWeight: FontWeight.w600,
            ),
      );
}

class _ChapterHeading extends StatelessWidget {
  final String label;

  const _ChapterHeading({super.key, required this.label});

  @override
  Widget build(BuildContext context) => Text(
        label,
        style: Theme.of(context).textTheme.displayMedium!.copyWith(
              fontFamily: DefaultTextStyle.of(context).style.fontFamily,
            ),
      );
}
