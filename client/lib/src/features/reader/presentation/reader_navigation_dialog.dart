import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../extensions/global_key.dart';
import '../data/book_filter.dart';
import '../data/current_book.dart';
import '../data/current_chapter.dart';
import '../data/filtered_books.dart';
import '../domain/book.dart';

const _chapterTargetSize = 52;

Future<bool?> showReaderNavigationDialog(BuildContext context) =>
    showDialog<bool>(
      context: context,
      builder: (_) => _ReaderNavigationDialog(),
    );

class _ReaderNavigationDialog extends ConsumerStatefulWidget {
  @override
  ConsumerState<_ReaderNavigationDialog> createState() =>
      _ReaderNavigationDialogState();
}

class _ReaderNavigationDialogState
    extends ConsumerState<_ReaderNavigationDialog> {
  @override
  Widget build(BuildContext context) {
    final filter = ref.read(bookFilterProvider.notifier);
    final books = ref.watch(filteredBooksProvider);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(false),
        ),
        surfaceTintColor: Colors.transparent,
        forceMaterialTransparency: true,
      ),
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: _SearchSliverPersistentHeader(
              onChanged: filter.filter,
            ),
          ),
          _BookSelectList(
            books: books,
            bookSelected: ref.read(currentBookProvider.notifier).set,
            chapterSelected: (x) {
              ref.read(currentChapterProvider.notifier).select(x);
              Navigator.of(context).pop(true);
            },
          ),
        ],
      ),
    );
  }
}

class _BookSelectList extends StatefulWidget {
  final List<Book> books;
  final void Function(Book) bookSelected;
  final void Function(int) chapterSelected;

  const _BookSelectList({
    required this.books,
    required this.bookSelected,
    required this.chapterSelected,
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

  @override
  void initState() {
    for (var i = 0; i < widget.books.length; ++i) {
      final controller = ExpansionTileController();
      _bookKeys.add(GlobalKey());
      _controllers.add(controller);

      // if (provider.selectedBookId == widget.books[i].id) {
      //   _expanded = controller;
      // }
    }

    // _initiallyExpanded = provider.initiallyExpandedBookId;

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
    final delay =
        (_expanded == null ? _kExpand : _kExpand * 1.1) * timeDilation;

    _tryCollapse(_expanded);
    _expanded = _controllers[index];
    // provider.selectBook(widget.books[index]);
    widget.bookSelected(widget.books[index]);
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
            // controller: _controllers[index],
            shape: Border.all(
              color: Colors.transparent,
              width: 0,
            ),
            collapsedShape: Border.all(
              color: Colors.transparent,
              width: 0,
            ),
            key: _bookKeys[index],
            // initiallyExpanded: _initiallyExpanded == widget.books[index].id,
            onExpansionChanged: (expanded) => _onExpansionChanged(
              expanded,
              index,
            ),
            showTrailingIcon: false,
            title: Text(
              widget.books[index].name,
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
                child: _NumberGrid(
                  maxValue: widget.books[index].chapters.length + 1,
                  onSelected: (i) {
                    widget.chapterSelected(i);
                    // store page offset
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

class _NumberGrid extends StatelessWidget {
  final void Function(int) onSelected;
  final int maxValue;

  const _NumberGrid({
    required this.onSelected,
    required this.maxValue,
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
        for (var i = 1; i < maxValue; ++i)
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
              onPressed: () => onSelected(i),
              child: Text(
                i.toString(),
              ),
            ),
          ),
      ],
    );
  }
}
