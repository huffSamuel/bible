import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:super_sliver_list/super_sliver_list.dart';

import '../../../core/common/entities/bible.dart';
import '../../../core/common/entities/book.dart';
import '../../../core/common/providers/current_bible.dart';
import '../../../core/common/providers/current_book.dart';
import '../../../core/common/providers/current_chapter.dart';
import '../../../core/presentation/widgets/number_select_grid.dart';
import '../../../core/util/strings.dart';

class SelectLocationScreen extends ConsumerStatefulWidget {
  const SelectLocationScreen({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      SetLocationScreenState();
}

class SetLocationScreenState extends ConsumerState<SelectLocationScreen> {
  String _filter = '';

  final _scrollController = ScrollController();
  final _listController = ListController();

  void _updateFilter(String text) {
    setState(() {
      _filter = text;
    });
  }

  @override
  void initState() {
    _scrollToCurrentBook();
    super.initState();
  }

  void _scrollToCurrentBook() {
    final currentBookIndex = ref.read(currentBookIndexProvider);

    if (!currentBookIndex.hasValue || currentBookIndex.value == null) {
      return;
    }

    Future.delayed(Duration(milliseconds: 250)).then((_) {
      _scrollToIndex(currentBookIndex.value!);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToIndex(int index) {
    _listController.animateToItem(
      index: index,
      scrollController: _scrollController,
      alignment: 0,
      duration: (_) => Duration(milliseconds: 250),
      curve: (_) => Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final bible = ref.watch(currentBibleProvider);
    final currentBook = ref.watch(currentBookIndexProvider);

    if (bible == null) {
      return Container();
    }

    final books = [
      ...bible.books.where((b) => Strings.containsIgnoreCase(b.name, _filter)),
    ];

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          controller: _scrollController,
          slivers: [
            SliverAppBar(title: Text('References'), centerTitle: true),
            SliverPersistentHeader(
              floating: true,
              delegate: _SearchSliverPersistentHeader(onChanged: _updateFilter),
            ),
            SliverBookList(
              listController: _listController,
              bible: bible,
              books: books,
              currentBookIndex: currentBook.value,
              onIndexSelected: _scrollToIndex,
            ),
          ],
        ),
      ),
    );
  }
}

class SliverBookList extends StatefulWidget {
  final List<Book> books;
  final Bible bible;
  final int? currentBookIndex;
  final void Function(int index) onIndexSelected;
  final ListController? listController;

  const SliverBookList({
    super.key,
    required this.books,
    required this.bible,
    this.currentBookIndex,
    required this.onIndexSelected,
    this.listController,
  });

  @override
  State<SliverBookList> createState() => _SliverBookListState();
}

class _SliverBookListState extends State<SliverBookList> {
  late final List<ExpansibleController> _expansionControllers;
  late final List<GlobalKey> _bookKeys;

  @override
  void initState() {
    _expansionControllers = List.generate(
      widget.books.length,
      (index) => ExpansibleController(),
    );

    _bookKeys = List.generate(widget.books.length, (index) => GlobalKey());

    if (widget.currentBookIndex != null) {
      Future.delayed(Duration(milliseconds: 250)).then((_) {
        _expansionControllers[widget.currentBookIndex!].expand();
      });
    }

    super.initState();
  }

  void _handleExpansionChanged(int changedIndex, bool expanded) {
    if (!expanded) {
      return;
    }

    for (var i = 0; i < _expansionControllers.length; i++) {
      if (i != changedIndex) {
        _expansionControllers[i].collapse();
      } else {
        widget.onIndexSelected(i);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SuperSliverList(
      listController: widget.listController,
      delegate: SliverChildBuilderDelegate(
        (context, index) => BookExpansionTile(
          key: _bookKeys[index],
          bible: widget.bible,
          book: widget.books[index],
          controller: _expansionControllers[index],
          onExpansionChanged: (e) => _handleExpansionChanged(index, e),
        ),
        childCount: widget.books.length,
      ),
    );
  }
}

class BookExpansionTile extends ConsumerWidget {
  final Bible bible;
  final Book book;
  final ExpansibleController? controller;
  final void Function(bool expanded) onExpansionChanged;

  const BookExpansionTile({
    super.key,
    required this.bible,
    required this.book,
    this.controller,
    required this.onExpansionChanged,
  });

  void _onChapterSelected(
    BuildContext context,
    WidgetRef ref,
    int chapterIndex,
  ) {
    final bookNotifier = ref.read(currentBookIndexProvider.notifier);
    bookNotifier.select(bible.books.indexOf(book));

    final chapterNotifier = ref.read(currentChapterIndexProvider.notifier);
    chapterNotifier.select(chapterIndex);

    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final noBorder = Border.all(color: Colors.transparent, width: 0);

    return ExpansionTile(
      onExpansionChanged: onExpansionChanged,
      controller: controller,
      expansionAnimationStyle: AnimationStyle(
        curve: Curves.easeInOut,
        duration: Duration(milliseconds: 250),
      ),
      title: Text(
        book.name,
        style: TextStyle(fontWeight: FontWeight.w500, letterSpacing: 1.1),
      ),
      shape: noBorder,
      collapsedShape: noBorder,
      showTrailingIcon: false,
      children: [
        Builder(
          builder: (context) {
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 8,
              ),
              child: NumberSelectGrid(
                onSelected: (index) => _onChapterSelected(context, ref, index),
                chapters: book.chapters,
              ),
            );
          },
        ),
      ],
    );
  }
}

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
        margin: const EdgeInsets.only(left: 8, right: 8),
        padding: const EdgeInsets.only(left: 12.0),
        decoration: ShapeDecoration(
          color: color,
          shape: StadiumBorder(side: BorderSide(color: color, width: 0)),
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

const _searchHeaderHeight = 44.0;

const borderlessInputDecoration = InputDecoration(
  border: InputBorder.none,
  focusedBorder: InputBorder.none,
  errorBorder: InputBorder.none,
  focusedErrorBorder: InputBorder.none,
  disabledBorder: InputBorder.none,
  enabledBorder: InputBorder.none,
);
