import 'package:bible/presentation/bible/reader/bible_page.dart';
import 'package:bible/presentation/bible/reader/reading_state_provider.dart';
import 'package:bible/presentation/bible/reader/reading_theme_provider.dart';
import 'package:bible/presentation/bible/routes.dart';
import 'package:bible/presentation/bible/table_of_contents/book_provider.dart';
import 'package:bible/presentation/bible/table_of_contents/books_provider.dart';
import 'package:bible/presentation/bible/table_of_contents/chapter_provider.dart';
import 'package:bible/presentation/bible/table_of_contents/filtered_books_provider.dart';
import 'package:bible/presentation/bible/table_of_contents/table_of_contents.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BibleView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        booksProvider,
        bookProvider,
        chapterProvider,
        readingStateProvider,
        filteredBooksProvider,
        readingThemeProvider,
      ],
      child: const Scaffold(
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
      view = const TableOfContents();
    default:
      throw Error();
  }
  return MaterialPageRoute(
    builder: (context) => view,
  );
}
