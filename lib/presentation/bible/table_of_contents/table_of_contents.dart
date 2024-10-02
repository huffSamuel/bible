import 'package:bible/providers/bible_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/bible/meta.dart';
import 'book_select_view.dart';
import 'books_provider.dart';

class TableOfContents extends StatefulWidget {
  const TableOfContents({super.key});

  @override
  State<TableOfContents> createState() => _TableOfContentsState();
}

class _TableOfContentsState extends State<TableOfContents> {
  String _filterText = '';

  bool _filter(MetaBook book) =>
      book.title.toLowerCase().contains(_filterText.toLowerCase());

  @override
  Widget build(BuildContext context) {
    final books = context.watch<TranslationMetadataProvider>();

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
              delegate: SearchSliverPersistentHeader(
                onChanged: (s) => setState(() {
                  _filterText = s;
                }),
              ),
            ),
            Consumer<TranslationMetadataProvider>(
              builder: (BuildContext context, TranslationMetadataProvider value,
                  Widget? child) {
                final translation = value.translation;

                if (translation == null) {
                  return CircularProgressIndicator();
                }

                return BookSelectView(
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

class SearchSliverPersistentHeader extends SliverPersistentHeaderDelegate {
  final height = 44.0;

  final void Function(String) onChanged;

  SearchSliverPersistentHeader({required this.onChanged});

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
