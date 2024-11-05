import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../common/common/meta_translation_provider.dart';
import '../../../common/common/reading_state_provider.dart';
import '../../bible/translations/domain/meta_translation.dart';
import '../data/select_book_chapter_provider.dart';

const _scrollDuration = Duration(milliseconds: 200);

double _scrollOffset = 0.0;

Future<bool?> showTableOfContentsDialog(BuildContext context) {
  return showDialog<bool>(context: context, builder: (_) => _TableOfContents());
}

class _TableOfContents extends StatefulWidget {
  @override
  State<_TableOfContents> createState() => _TableOfContentsState();
}

class _TableOfContentsState extends State<_TableOfContents> {
  late ScrollController _controller;
  String _filterText = '';

  @override
  void initState() {
    _controller = ScrollController(initialScrollOffset: _scrollOffset);

    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool _filter(MetaBook book) => book.title.toLowerCase().contains(
        _filterText.toLowerCase(),
      );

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
  final _bookKeys = <GlobalKey>[];
  final _controllers = <ExpansionTileController>[];

  ExpansionTileController? _expanded;

  void _scrollToSelectedContent(GlobalKey key) {
    final keyContext = key.currentContext;

    if (keyContext != null) {
      Future.delayed(Duration(milliseconds: 200), () {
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

    _initiallyExpanded = provider.selectedBookId;
    if (provider.selectedChapter != null) {
      // WidgetsBinding.instance.addPostFrameCallback((_) {
      //   Scrollable.ensureVisible(
      //     _chapterKeys[provider.selectedBookId!]![provider.selectedChapter!]
      //         .currentContext!,
      //     alignmentPolicy: ScrollPositionAlignmentPolicy.keepVisibleAtEnd,
      //     duration: Duration(milliseconds: 0),
      //   );
      // });
    }
    super.initState();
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
    provider.selectBook(widget.books[index].id);
    readingState.setBook(widget.books[index].file);
    _initiallyExpanded = widget.books[index].id;
    _scrollToSelectedContent(_bookKeys[index]);
    // Scrollable.ensureVisible(_bookKeys[index].currentContext!);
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
            onExpansionChanged: (expanded) {
              if (expanded) {
                _expand(index);
              } else {
                _collapse(index);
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
                    provider.selectChapter(i);
                    readingState.setChapter(i);
                    _scrollOffset =
                        Scrollable.of(context).deltaToScrollOrigin.distance;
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
    final tapTargetWidth = 52;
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
