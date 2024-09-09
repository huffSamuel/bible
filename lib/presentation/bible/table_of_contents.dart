import 'dart:convert';

import 'package:bible/data/bible/meta.dart';
import 'package:bible/data/usfm_parser.dart';
import 'package:bible/main.dart';
import 'package:bible/presentation/bible/translation_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class TableOfContents extends StatefulWidget {
  @override
  State<TableOfContents> createState() => _TableOfContentsState();
}

class _TableOfContentsState extends State<TableOfContents> {
  final _navigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: HeroControllerScope(
        controller: MaterialApp.createMaterialHeroController(),
        child: Navigator(
          key: _navigatorKey,
          initialRoute: routeSelectBook,
          onGenerateRoute: _onGenerateRoute,
        ),
      ),
      // body: book == null ? Container() : BookSelectView(meta: book!),
    );
  }
}

const routeSelectBook = 'select_book';
const routeSelectChapter = 'select_chapter';
const routeSelectVerse = 'select_verse';

Route<Widget> _createRoute(Widget child, RouteSettings settings) {
  return PageRouteBuilder(
    settings: settings,
    pageBuilder: (context, animation, secondaryAnimation) => child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      const begin = 0.0;
      const end = 1.0;
      const curve = Curves.ease;

      var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

      return child;
      // return FadeTransition(
      //   opacity: animation.drive(tween),
      //   child: child,
      // );
    },
  );
}

Route<Widget> _onGenerateRoute(RouteSettings settings) {
  final page = switch (settings.name) {
    routeSelectBook => BookSelectView(),
    routeSelectChapter => ChapterSelectView(),
    routeSelectVerse => VerseSelectView(),
    _ => throw StateError('Unexpected route name: ${settings.name}!')
  };

  return _createRoute(
    page,
    settings,
  );
}

class VerseSelectView extends StatelessWidget {
  const VerseSelectView({super.key});

  @override
  Widget build(BuildContext context) {
    final book = context.watch<BookProvider>();
    final chapter = context.watch<ChapterProvider>();

    if (chapter.chapter == null) {
      return Container();
    }

    return Column(
      children: [
        Row(
          children: [
            Icon(Icons.arrow_back),
            Hero(
                tag: 'book_${book.book!.title}', child: Text(book.book!.title)),
            Hero(tag: 'chapter_1', child: Text('1'))
          ],
        ),
        GridView.count(
          physics: NeverScrollableScrollPhysics(),
          crossAxisSpacing: 6.0,
          mainAxisSpacing: 6.0,
          crossAxisCount: 6,
          shrinkWrap: true,
          children: [
            for (var i = 0; i < chapter.chapter!; ++i)
              AspectRatio(
                aspectRatio: 1,
                child: FilledButton.tonal(
                  style: FilledButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    (i + 1).toString(),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class ChapterSelectView extends StatelessWidget {
  const ChapterSelectView({super.key});

  @override
  Widget build(BuildContext context) {
    final book = context.watch<BookProvider>();
    final chapter = context.read<ChapterProvider>();

    if (book.book == null) {
      return Container();
    }

    return Column(
      children: [
        Row(
          children: [
            Icon(Icons.arrow_back),
            Hero(tag: 'book_${book.book!.title}', child: Text(book.book!.title))
          ],
        ),
        GridView.count(
          physics: NeverScrollableScrollPhysics(),
          crossAxisSpacing: 6.0,
          mainAxisSpacing: 6.0,
          crossAxisCount: 6,
          shrinkWrap: true,
          children: [
            for (var i = 0; i < book.book!.chapters.length; ++i)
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
                    chapter.getChapter(i);
                    Navigator.of(context).pushNamed(
                      routeSelectVerse,
                      arguments: book.book!.chapters[i],
                    );
                  },
                  child: Hero(
                    tag: 'chapter_${(i + 1).toString()}',
                    child: Text(
                      (i + 1).toString(),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}

class BookSelectView extends StatelessWidget {
  const BookSelectView({super.key});

  @override
  Widget build(BuildContext context) {
    final meta = context.watch<TranslationProvider>();
    final bookProvider = context.read<BookProvider>();

    if (meta.translation == null) {
      return Container();
    }

    return ListView.builder(
      itemCount: meta.translation!.books.length,
      itemBuilder: (context, index) => ListTile(
        onTap: () {
          bookProvider.getBook(meta.translation!.books[index].id);

          Navigator.of(context).pushNamed(
            routeSelectChapter,
            arguments: meta.translation!.books[index],
          );
        },
        title: Hero(
          tag: 'book_${meta.translation!.books[index].title}',
          child: Text(
            meta.translation!.books[index].title,
          ),
        ),
      ),
    );
  }
}
