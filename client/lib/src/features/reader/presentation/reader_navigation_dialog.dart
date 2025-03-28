import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../extensions/global_key.dart';
import '../data/providers/book_filter.dart';
import '../data/providers/current_book.dart';
import '../data/providers/current_chapter.dart';
import '../data/providers/filtered_books.dart';
import '../domain/book.dart';

const _chapterTargetSize = 52;

// TODO: Not an ideal solution. Consider a dialog service.
bool _navigationDialogDisplayed = false;

Future<bool?> showReaderNavigationDialog(BuildContext context) async {
  if (_navigationDialogDisplayed) {
    return false;
  }

  _navigationDialogDisplayed = true;

  final result = await showDialog<bool>(
    context: context,
    builder: (_) => _ReaderNavigationDialog(),
  );

  _navigationDialogDisplayed = false;

  return result;
}

class _ReaderNavigationDialog extends ConsumerStatefulWidget {
  @override
  ConsumerState<_ReaderNavigationDialog> createState() =>
      _ReaderNavigationDialogState();
}

class _ReaderNavigationDialogState
    extends ConsumerState<_ReaderNavigationDialog> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
  }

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
        controller: _scrollController,
        shrinkWrap: true,
        slivers: [
          SliverPersistentHeader(
            pinned: true,
            delegate: _SearchSliverPersistentHeader(
              onChanged: filter.filter,
            ),
          ),
          _BookSelectList(
            books: books,
            controller: _scrollController,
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

class _BookSelectList extends ConsumerStatefulWidget {
  final List<Book> books;
  final void Function(Book) bookSelected;
  final void Function(int) chapterSelected;
  final ScrollController controller;

  const _BookSelectList({
    required this.books,
    required this.bookSelected,
    required this.chapterSelected,
    required this.controller,
  });

  @override
  ConsumerState<_BookSelectList> createState() => _BookSelectListState();
}

const _kExpand = Duration(milliseconds: 200);
const _kCollapsedTileExtent = 48.0;

class _BookSelectListState extends ConsumerState<_BookSelectList> {
  final _bookKeys = <GlobalKey>[];
  final _controllers = <ExpansionTileController>[];

  ExpansionTileController? _expanded;
  String? _initiallyExpanded;

  @override
  void initState() {
    final currentBook = ref.read(currentBookProvider);

    _initiallyExpanded = currentBook?.name;

    for (var i = 0; i < widget.books.length; ++i) {
      final controller = ExpansionTileController();
      _bookKeys.add(GlobalKey());
      _controllers.add(controller);

      if (widget.books[i].name == _initiallyExpanded) {
        _expanded = controller;

        SchedulerBinding.instance.addPostFrameCallback((_) async {
          _scrollToElement(i);
        });
      }
    }

    super.initState();
  }

  Future<void> _scrollToElement(int index) async {
    final screenHeight = MediaQuery.of(context).size.height;
    var offset = _kCollapsedTileExtent * index;

    if (offset > screenHeight) {
      offset -= screenHeight;
    }

    await widget.controller.animateTo(
      offset,
      duration: _kExpand,
      curve: Curves.easeOut,
    );

    Future.delayed(_kExpand)
        .then((_) => _bookKeys[index].ensureContentVisible());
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
    _initiallyExpanded = widget.books[index].name;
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
            initiallyExpanded: _initiallyExpanded == widget.books[index].name,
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
            theme.colorScheme.surface.withValues(alpha: 0),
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
