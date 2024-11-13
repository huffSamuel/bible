import 'package:bible/src/features/bible/reader/data/reader_settings_repository.dart';
import 'package:bible/src/features/theme/data/theme_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'src/common/common/meta_translation_provider.dart';
import 'src/features/bible/reader/data/reading_state_provider.dart';
import 'src/features/bible/reader/data/reader_settings_provider.dart';
import 'src/features/theme/data/theme_provider.dart';
import 'src/features/select_book_chapter/data/select_book_chapter_provider.dart';
import 'src/features/wip/app_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  runApp(MyApp(
    prefs: prefs,
  ));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;

  const MyApp({super.key, required this.prefs});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        themeProvider(ThemeRepository(prefs: prefs)),
        readerSettingsProvider(ReaderSettingsRepository(prefs: prefs)),
        metaTranslationProvider,
        readingStateProvider,
        selectBookChapterProvider,
      ],
      child: Consumer<ThemeProvider>(builder: (context, state, _) {
        return MaterialApp(
          title: 'Flutter Demo',
          debugShowCheckedModeBanner: false,
          theme: state.themeData,
          home: AppShell(),
        );
      }),
    );
  }
}
