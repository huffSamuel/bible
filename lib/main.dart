import 'package:bible/data/bible/bible_service.dart';
import 'package:bible/presentation/bible/translation_provider.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'presentation/bible/bible_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  ThemeData _theme() {
    var t = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.white,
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
            create: (_) => TranslationProvider(TranslationRepository())),
        ChangeNotifierProxyProvider<TranslationProvider, BookProvider>(
          create: (_) => BookProvider(null),
          update: (_, translation, __) => BookProvider(translation),
        ),
        ChangeNotifierProxyProvider<BookProvider, ChapterProvider>(
          create: (_) => ChapterProvider(null),
          update: (_, book, __) => ChapterProvider(book),
        )
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.dark,
        darkTheme: _theme(),
        home: BiblePage(),
      ),
    );
  }
}
