import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../data/bible/meta.dart';
import '../reader/reading_state_provider.dart';
import 'book_provider.dart';
import 'chapters_grid.dart';

const _scrollDelay = Duration(milliseconds: 100);
const _scrollDuration = Duration(milliseconds: 200);

class BookSelectView extends StatefulWidget {
  final List<MetaBook> books;

  const BookSelectView({
    super.key,
    required this.books,
  });

  @override
  State<BookSelectView> createState() => _BookSelectViewState();
}

class _BookSelectViewState extends State<BookSelectView> {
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
    final bookProvider = context.read<BookProvider>();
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
                child: ChapterGrid(
                  chapters: widget.books[index].chapters.length,
                  onChapterSelected: (i) {
                    bookProvider.selectBook(widget.books[index].id);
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
