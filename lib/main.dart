import 'package:bible/src/features/bible/reader/data/reader_state_repository.dart';
import 'package:bible/src/features/bible/translations/data/bible_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'src/features/bible/reader/data/bible_provider.dart';
import 'src/common/data/object_box.dart';
import 'src/common/data/object_box_provider.dart';
import 'src/features/bible/reader/data/reader_settings_provider.dart';
import 'src/features/bible/reader/data/reader_settings_repository.dart';
import 'src/features/bible/reader/data/reader_state_provider.dart';
import 'src/features/select_book_chapter/data/select_book_chapter_provider.dart';
import 'src/features/select_version/data/version_repository.dart';
import 'src/features/theme/data/theme_provider.dart';
import 'src/features/theme/data/theme_repository.dart';
import 'src/features/wip/app_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  WidgetsFlutterBinding.ensureInitialized();

// TODO: Seed the database if the mdb doesn't exist
  final objectBox = await ObjectBox.create();
  final prefs = await SharedPreferences.getInstance();

  runApp(MyApp(
    prefs: prefs,
    objectBox: objectBox,
  ));
}

class MyApp extends StatelessWidget {
  final SharedPreferences prefs;
  final ObjectBox objectBox;

  const MyApp({
    super.key,
    required this.prefs,
    required this.objectBox,
  });

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        themeProvider(ThemeRepository(prefs: prefs)),
        readerSettingsProvider(ReaderSettingsRepository(prefs: prefs)),
        metaTranslationProvider(objectBox.versionBox, prefs,),
        readingStateProvider(
          ReaderStateRepository(prefs: prefs),
          BibleRepository(
            box: objectBox.versionBox,
            prefs: prefs,
          ),
        ),
        selectBookChapterProvider,
        objectBoxProvider(objectBox),
        Provider<VersionRepository>(
          create: (_) => VersionRepository(
            box: objectBox.versionBox,
          ),
        ),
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
