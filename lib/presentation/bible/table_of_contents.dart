import 'dart:math';

import 'package:bible/providers/meta_translation_provider.dart';

import '../../providers/meta_book_provider.dart';
import '../../providers/reading_state_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../data/bible/meta.dart';

const _scrollDelay = Duration(milliseconds: 100);
const _scrollDuration = Duration(milliseconds: 200);

final tableOfContentsKey = GlobalKey();

class TableOfContents extends StatefulWidget {
  const TableOfContents({super.key});

  @override
  State<TableOfContents> createState() => _TableOfContentsState();
}

class _TableOfContentsState extends State<TableOfContents> {
  String _filterText = '';

  bool _filter(MetaBook book) => book.title.toLowerCase().contains(
        _filterText.toLowerCase(),
      );

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        forceMaterialTransparency: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: CustomScrollView(
          slivers: [
            SliverPersistentHeader(
              pinned: true,
              delegate: _SearchSliverPersistentHeader(
                onChanged: (s) => setState(() {
                  _filterText = s;
                }),
              ),
            ),
            Consumer<MetaTranslationProvider>(
              builder: (context, value, Widget? child) {
                final translation = value.translation;
        
                if (translation == null) {
                  return CircularProgressIndicator();
                }
        
                return _BookSelectView(
                  books: translation.books.where(_filter).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _SearchSliverPersistentHeader extends SliverPersistentHeaderDelegate {
  final height = 44.0;

  final void Function(String) onChanged;

  _SearchSliverPersistentHeader({required this.onChanged});

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    final theme = Theme.of(context);
    final color = theme.colorScheme.surfaceContainerHighest;

    return Container(
      padding: const EdgeInsets.only(left: 12.0),
      decoration: ShapeDecoration(
        color: color,
        shape: StadiumBorder(
          side: BorderSide(
            color: color,
            width: 0,
          ),
        ),
      ),
      child: Center(
        child: TextField(
          decoration: borderlessInputDecoration.copyWith(
            alignLabelWithHint: true,
            hintText: 'Search',
            prefixIcon: const Icon(Icons.search),
          ),
          onChanged: onChanged,
        ),
      ),
    );
  }

  @override
  double get maxExtent => height;

  @override
  double get minExtent => height;

  @override
  bool shouldRebuild(covariant SliverPersistentHeaderDelegate oldDelegate) {
    return false;
  }
}

const borderlessInputDecoration = InputDecoration(
  border: InputBorder.none,
  focusedBorder: InputBorder.none,
  errorBorder: InputBorder.none,
  focusedErrorBorder: InputBorder.none,
  disabledBorder: InputBorder.none,
  enabledBorder: InputBorder.none,
);

class _BookSelectView extends StatefulWidget {
  final List<MetaBook> books;

  const _BookSelectView({
    required this.books,
  });

  @override
  State<_BookSelectView> createState() => _BookSelectViewState();
}

class _BookSelectViewState extends State<_BookSelectView> {
  String? _initiallyExpanded;

  void _scrollToSelectedContent(GlobalKey expansionTileKey) {
    final keyContext = expansionTileKey.currentContext;
    if (keyContext != null) {
      Future.delayed(_scrollDelay).then((value) {
        if (!keyContext.mounted) {
          return;
        }

        Scrollable.ensureVisible(
          keyContext,
          duration: _scrollDuration,
          curve: Curves.easeInOut,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final readingState = context.read<ReadingStateProvider>();

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final key = GlobalKey();

          return ExpansionTile(
            shape: Border.all(
              color: Colors.transparent,
              width: 0,
            ),
            collapsedShape: Border.all(
              color: Colors.transparent,
              width: 0,
            ),
            key: key,
            initiallyExpanded: _initiallyExpanded == widget.books[index].id,
            onExpansionChanged: (expanded) {
              if (expanded) {
                readingState.setBook(widget.books[index].file);
                _initiallyExpanded = widget.books[index].id;
                _scrollToSelectedContent(key);
              }
            },
            showTrailingIcon: false,
            title: Text(
              widget.books[index].title,
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 18,
                letterSpacing: 1.1,
              ),
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: _ChapterGrid(
                  chapters: widget.books[index].chapters.length,
                  onChapterSelected: (i) {
                    readingState.setChapter(i);
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          );
        },
        childCount: widget.books.length,
      ),
    );
  }
}

class _ChapterGrid extends StatelessWidget {
  final void Function(int) onChapterSelected;
  final int chapters;

  const _ChapterGrid({
    required this.onChapterSelected,
    required this.chapters,
  });

  @override
  Widget build(BuildContext context) {
    final tapTargetWidth = 76;
    final spacing = 6;

    final width = MediaQuery.of(context).size.width;
    final count = ((width - spacing) / (tapTargetWidth + spacing)).floor();

    return GridView.count(
      physics: NeverScrollableScrollPhysics(),
      crossAxisSpacing: 6.0,
      mainAxisSpacing: 6.0,
      crossAxisCount: count,
      shrinkWrap: true,
      children: [
        for (var i = 0; i < chapters; ++i)
          AspectRatio(
            aspectRatio: 1,
            child: FilledButton.tonal(
              style: FilledButton.styleFrom(
                backgroundColor:
                    Theme.of(context).colorScheme.surfaceContainerHigh,
                padding: EdgeInsets.zero,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
              onPressed: () {
                onChapterSelected(i);
              },
              child: Text(
                (i + 1).toString(),
              ),
            ),
          ),
      ],
    );
  }
}
