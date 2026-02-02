import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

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

  void _updateFilter(String text) {
    setState(() {
      _filter = text;
    });
  }

  @override
  Widget build(BuildContext context) {
    final bible = ref.watch(currentBibleProvider);

    if (bible == null) {
      return Container();
    }

    final books = [
      ...bible.books.where((b) => Strings.containsIgnoreCase(b.name, _filter)),
    ];

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverAppBar(title: Text('References'), centerTitle: true),
            SliverPersistentHeader(
              floating: true,
              delegate: _SearchSliverPersistentHeader(onChanged: _updateFilter),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) =>
                    BookExpansionTile(bible: bible, book: books[index]),
                childCount: books.length,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BookExpansionTile extends ConsumerWidget {
  final Bible bible;
  final Book book;

  const BookExpansionTile({super.key, required this.bible, required this.book});

  void _onChapterSelected(BuildContext context, WidgetRef ref, int chapterIndex) {
    final bookNotifier = ref.read(currentBookIndexProvider.notifier);
    bookNotifier.select(bible.books.indexOf(book));

    final chapterNotifier = ref.read(currentChapterIndexProvider.notifier);
    chapterNotifier.select(chapterIndex);

    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ExpansionTile(
      expansionAnimationStyle: AnimationStyle(
        curve: Curves.easeInOut,
        duration: Duration(milliseconds: 250),
      ),
      title: Text(
        book.name,
        style: TextStyle(fontWeight: FontWeight.w500, letterSpacing: 1.1),
      ),
      shape: Border.all(color: Colors.transparent, width: 0),
      collapsedShape: Border.all(color: Colors.transparent, width: 0),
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
