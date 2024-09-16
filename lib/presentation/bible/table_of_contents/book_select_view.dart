import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/bible/meta.dart';
import '../reader/bible_page.dart';
import '../reader/reading_state_provider.dart';
import 'book_provider.dart';

class BookSelectView extends StatelessWidget {
  final List<MetaBook> books;

  const BookSelectView({super.key, required this.books});

  void _scrollToSelectedContent(GlobalKey expansionTileKey) {
    final keyContext = expansionTileKey.currentContext;
    if (keyContext != null) {
      Future.delayed(Duration(milliseconds: 200)).then((value) {
        Scrollable.ensureVisible(keyContext,
            duration: Duration(milliseconds: 200));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final bookProvider = context.read<BookProvider>();
    final readingState = context.read<ReadingStateProvider>();

    final tapTargetWidth = 76;
    final spacing = 6;

    final width = MediaQuery.of(context).size.width;
    final count = ((width - spacing) / (tapTargetWidth + spacing)).floor();

    return ListView.builder(
        shrinkWrap: true,
        itemCount: books.length,
        itemBuilder: (context, index) {
          final key = GlobalKey();

          return ExpansionTile(
            key: key,
            onExpansionChanged: (expanded) {
              // TODO: This expands the tile first, then scrolls to content
              // I would like this to do both at the same time over the same
              // duration.
              _scrollToSelectedContent(key);
              if (expanded) {
                readingState.setBook(books[index]);
              }
            },
            showTrailingIcon: false,
            title: Text(
              books[index].title,
            ),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                child: GridView.count(
                  physics: NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 6.0,
                  mainAxisSpacing: 6.0,
                  crossAxisCount: count,
                  shrinkWrap: true,
                  children: [
                    for (var i = 0; i < books[index].chapters.length; ++i)
                      AspectRatio(
                        aspectRatio: 1,
                        child: FilledButton.tonal(
                          style: FilledButton.styleFrom(
                            padding: EdgeInsets.zero,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                          ),
                          onPressed: () {
                            bookProvider.selectBook(books[index].id);
                            readingState.setChapter(i);
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (c) => BiblePage(),
                              ),
                            );
                          },
                          child: Text(
                            (i + 1).toString(),
                          ),
                        ),
                      ),
                  ],
                ),
              )
            ],
          );
        });
  }
}
