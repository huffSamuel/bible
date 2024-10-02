import 'package:bible/providers/bible_provider.dart';
import 'package:bible/providers/bible_repository_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'reader/bible_page.dart';
import 'reader/reading_state_provider.dart';
import 'reader/reading_theme_provider.dart';
import 'routes.dart';
import 'table_of_contents/book_provider.dart';
import 'table_of_contents/books_provider.dart';
import 'table_of_contents/chapter_provider.dart';
import 'table_of_contents/table_of_contents.dart';

class BibleView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        bibleRepositoryProvider,
        translationMetadataProvider,
        booksProvider,
        bookProvider,
        chapterProvider,
        readingStateProvider,
        readingThemeProvider,
      ],
      child: const Scaffold(
        // TODO: Bottom navigation bar
        body: Navigator(
          onGenerateRoute: onGenerateRoute,
          initialRoute: 'reader',
        ),
      ),
    );
  }
}

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  Widget view;

  switch (settings.name) {
    case BibleRoutes.reader:
      view = const BiblePage();
    case BibleRoutes.tableOfContents:
      view = const TableOfContents(
        key: GlobalObjectKey('toc')
      );
    default:
      throw Error();
  }
  return MaterialPageRoute(
    builder: (context) => view,
  );
}
