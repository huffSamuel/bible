import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';

import '../../../common/common/meta_translation_provider.dart';
import '../../../common/common/reading_state_provider.dart';
import '../../../extensions/global_key.dart';
import '../../bible/translations/domain/meta_translation.dart';
import '../data/select_book_chapter_provider.dart';

const _chapterTargetSize = 52;

Future<bool?> showTableOfContentsDialog(BuildContext context) {
  return showDialog<bool>(context: context, builder: (_) => _TableOfContents());
}

class _TableOfContents extends StatefulWidget {
  @override
  State<_TableOfContents> createState() => _TableOfContentsState();
}

class _TableOfContentsState extends State<_TableOfContents> {
  late ScrollController _controller;

  final _filterController = StreamController<String>()..add('');

  @override
  void initState() {
    print('Restoring scroll offset: ${_provider.scrollOffset}');
    _controller = ScrollController(initialScrollOffset: _provider.scrollOffset);

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  SelectBookChapterProvider get _provider =>
      context.read<SelectBookChapterProvider>();

  void _setFilter(String filter) => _filterController.add(filter);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(false),
        ),
        surfaceTintColor: Colors.transparent,
        forceMaterialTransparency: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: CustomScrollView(
          controller: _controller,
          slivers: [
            SliverPersistentHeader(
              pinned: true,
              delegate: _SearchSliverPersistentHeader(
                onChanged: _setFilter,
              ),
            ),
            Consumer<MetaTranslationProvider>(
              builder: (context, value, child) {
                final translation = value.translation;

                if (translation == null) {
                  return Container();
                }

                return StreamBuilder(
                  stream: _filterController.stream,
                  builder: (context, snapshot) {
                    if (snapshot.hasError || !snapshot.hasData) {
                      return SliverToBoxAdapter(child: Container());
                    }

                    final books = translation.books
                        .where(
                          (b) => b.title.toLowerCase().contains(snapshot.data!),
                        )
                        .toList();

                    return _BookSelectList(books: books);
                  },
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

const _searchHeaderHeight = 44.0;

class _SearchSliverPersistentHeader extends SliverPersistentHeaderDelegate {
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
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            theme.colorScheme.surface,
            theme.colorScheme.surface.withOpacity(0),
          ],
        ),
      ),
      child: Container(
        margin: const EdgeInsets.only(
          left: 8,
          right: 8,
        ),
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
      ),
    );
  }

  @override
  double get maxExtent => _searchHeaderHeight;

  @override
  double get minExtent => _searchHeaderHeight;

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

class _BookSelectList extends StatefulWidget {
  final List<MetaBook> books;

  const _BookSelectList({
    required this.books,
  });

  @override
  State<_BookSelectList> createState() => _BookSelectListState();
}

const _kExpand = Duration(milliseconds: 200);

class _BookSelectListState extends State<_BookSelectList> {
  String? _initiallyExpanded;
  final _bookKeys = <GlobalKey>[];
  final _controllers = <ExpansionTileController>[];

  ExpansionTileController? _expanded;

  SelectBookChapterProvider get provider =>
      context.read<SelectBookChapterProvider>();

  ReadingStateProvider get readingState => context.read<ReadingStateProvider>();

  @override
  void initState() {
    for (var i = 0; i < widget.books.length; ++i) {
      final controller = ExpansionTileController();
      _bookKeys.add(GlobalKey());
      _controllers.add(controller);

      if (provider.selectedBookId == widget.books[i].id) {
        _expanded = controller;
      }
    }

    _initiallyExpanded = provider.initiallyExpandedBookId;

    super.initState();
  }

  void _onExpansionChanged(bool expanded, int index) {
    if (expanded) {
      _expand(index);
    } else {
      _collapse(index);
    }
  }

  void _tryCollapse(ExpansionTileController? controller) {
    try {
      controller?.collapse();
    } on Error {
      // NOP
    }
  }

  void _expand(int index) {
    final delay = (_expanded == null ? _kExpand : _kExpand * 1.1) * timeDilation;

    _tryCollapse(_expanded);
    _expanded = _controllers[index];
    provider.selectBook(widget.books[index]);
    Future.delayed(delay).then((_) => _bookKeys[index].ensureContentVisible());
  }

  void _collapse(int index) {
    _tryCollapse(_expanded);
    _expanded = null;
  }

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          return ExpansionTile(
            expansionAnimationStyle: AnimationStyle(
              curve: Curves.easeIn,
              duration: _kExpand,
            ),
            controller: _controllers[index],
            shape: Border.all(
              color: Colors.transparent,
              width: 0,
            ),
            collapsedShape: Border.all(
              color: Colors.transparent,
              width: 0,
            ),
            key: _bookKeys[index],
            initiallyExpanded: _initiallyExpanded == widget.books[index].id,
            onExpansionChanged: (expanded) => _onExpansionChanged(
              expanded,
              index,
            ),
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
                    provider.selectChapter(i);
                    provider.setScrollOffset(
                        Scrollable.of(context).deltaToScrollOrigin.distance);
                    Navigator.of(context).pop(true);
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
    final spacing = 6;

    final width = MediaQuery.of(context).size.width;
    final count = ((width - spacing) / (_chapterTargetSize + spacing)).floor();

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
              onPressed: () => onChapterSelected(i),
              child: Text(
                (i + 1).toString(),
              ),
            ),
          ),
      ],
    );
  }
}
