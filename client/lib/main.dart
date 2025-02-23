import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'src/common/data/object_box_provider.dart';
import 'src/common/ioc.dart';
import 'src/features/deprecated/reader/data/bible_provider.dart';
import 'src/features/deprecated/reader/data/reader_settings_provider.dart';
import 'src/features/deprecated/reader/data/reader_settings_repository.dart';
import 'src/features/deprecated/reader/data/reader_state_provider.dart';
import 'src/features/deprecated/reader/data/reader_state_repository.dart';
import 'src/features/select_book_chapter/data/select_book_chapter_provider.dart';
import 'src/features/select_book_chapter/data/select_book_chapter_repository.dart';
import 'src/features/select_version/data/version_repository.dart';
import 'src/features/theme/data/theme_provider.dart';
import 'src/features/theme/data/theme_repository.dart';
import 'src/features/wip/app_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await configureDependencies();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        themeProvider(ThemeRepository(prefs: ioc())),
        readerSettingsProvider(ReaderSettingsRepository(prefs: ioc())),
        metaTranslationProvider,
        readingStateProvider(
          ReaderStateRepository(prefs: ioc()),
          ioc(),
        ),
        selectBookChapterProvider(SelectBookChapterRepository(
          prefs: ioc(),
        )),
        objectBoxProvider(ioc()),
        Provider<VersionRepository>(
          create: (_) => VersionRepository(
            box: ioc(),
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
