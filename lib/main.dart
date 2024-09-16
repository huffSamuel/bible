import 'package:bible/presentation/bible/table_of_contents/filtered_books_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'data/bible/bible_service.dart';
import 'presentation/bible/reader/reading_state_provider.dart';
import 'presentation/bible/table_of_contents/book_provider.dart';
import 'presentation/bible/table_of_contents/books_provider.dart';
import 'presentation/bible/table_of_contents/chapter_provider.dart';
import 'presentation/bible/table_of_contents/table_of_contents.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  ThemeData _theme() {
    var t = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xf8f7f6),
        brightness: Brightness.light,
      ),
      useMaterial3: true,
    );

    return t.copyWith(textTheme: GoogleFonts.openSansTextTheme());
  }

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
            create: (_) => BooksProvider(TranslationRepository())),
        ChangeNotifierProxyProvider<BooksProvider, BookProvider>(
          create: (_) => BookProvider(null),
          update: (_, translation, __) => BookProvider(translation),
        ),
        ChangeNotifierProxyProvider<BookProvider, ChapterProvider>(
          create: (_) => ChapterProvider(null),
          update: (_, book, __) => ChapterProvider(book),
        ),
        ChangeNotifierProvider(create: (_) => ReadingStateProvider()),
        ChangeNotifierProxyProvider<BooksProvider, FilteredBooksProvider>(
          create: (c) => FilteredBooksProvider(provider: null),
          update: (c, b, p) => FilteredBooksProvider(provider: b),
        )
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.dark,
        darkTheme: _theme(),
        home: TableOfContents(),
      ),
    );
  }
}
