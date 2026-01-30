import 'package:bible/src/core/presentation/number_select_grid.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../common/common/callback.dart';
import '../../../core/extensions/global_key.dart';
import '../../core/data/book.dart';
import '../data/providers/book_filter.dart';
import '../data/providers/current_book.dart';
import '../data/providers/current_chapter.dart';
import '../data/providers/filtered_books.dart';

Future<bool?> showReaderNavigationDialog(BuildContext context) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (_) => _ReaderNavigationDialog(),
  );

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
  final _navigatorKey = GlobalKey<NavigatorState>();

  Book? _book;

  @override
  void initState() {
    super.initState();
  }

  Route<Widget> _onGenerateRoute(RouteSettings settings) {
    final page = switch (settings.name) {
      'select_book' => _BookChapterSelect(
          controller: _scrollController,
          onChapterSelected: (book, chapter) async {
            await ref.read(currentBookProvider.notifier).set(book);
            await ref.read(currentChapterProvider.notifier).select(chapter);

            Navigator.of(context).pop(true);

            // _selectVerse
          },
        ),
      'select_verse' => Text('Select verse'),
      _ => Text('foo'),
    };

    return MaterialPageRoute(
      builder: (c) => page,
      settings: settings,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(false),
        ),
        title: _book == null ? null : Text('Verse'),
        surfaceTintColor: Colors.transparent,
        forceMaterialTransparency: true,
      ),
      body: Navigator(
        key: _navigatorKey,
        initialRoute: 'select_book',
        onGenerateRoute: _onGenerateRoute,
      ),
    );
  }
}

class _BookChapterSelect extends ConsumerWidget {
  final ScrollController controller;
  final Callback2<Book, int> onChapterSelected;

  const _BookChapterSelect({
    required this.controller,
    required this.onChapterSelected,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.read(bookFilterProvider.notifier);
    final books = ref.watch(filteredBooksProvider);

    return CustomScrollView(
      controller: controller,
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
          controller: controller,
          chapterSelected: onChapterSelected,
        ),
      ],
    );
  }
}

class _BookSelectList extends ConsumerStatefulWidget {
  final List<Book> books;
  final void Function(Book, int) chapterSelected;
  final ScrollController controller;

  const _BookSelectList({
    required this.books,
    required this.chapterSelected,
    required this.controller,
  });

  @override
  ConsumerState<_BookSelectList> createState() => _BookSelectListState();
}

const _kExpand = Duration(milliseconds: 250);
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
    return Future.delayed(_kExpand).then((_) async {
      // This is where the expansion tile is anchored in the list
      final tileAnchor = _kCollapsedTileExtent * index;

      double? target;

      // If the selected tile is ABOVE the current viewport
      if (tileAnchor < widget.controller.offset) {
        target = tileAnchor;
      }
      // We can assume it is SO FAR below the current viewport 
      // that the sliver isn't hydrated with a context yet
      else if (_bookKeys[index].currentContext == null) {
        // TODO: Approximate a scroll position then figure out how to 
        // get an exact scroll position
      } else if (_bookKeys[index].shouldEnsureVisible()) {
        final rb =
            _bookKeys[index].currentContext!.findRenderObject() as RenderBox;
        final extent = rb.size.height + _kCollapsedTileExtent;

        target = (extent > widget.controller.position.viewportDimension)
            ? tileAnchor
            : tileAnchor +
                extent -
                widget.controller.position.viewportDimension;
      }

      if (target != null) {
        await widget.controller.animateTo(
          target,
          duration: Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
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
    _tryCollapse(_expanded);
    _expanded = _controllers[index];
    _initiallyExpanded = widget.books[index].name;

    _scrollToElement(index);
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
                child: NumberSelectGrid(
                  max: widget.books[index].chapters.length + 1,
                  onSelected: (i) {
                    widget.chapterSelected(widget.books[index], i);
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
