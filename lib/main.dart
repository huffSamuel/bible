import 'package:bible/src/common/common/meta_translation_provider.dart';
import 'package:bible/src/common/common/reading_state_provider.dart';
import 'package:bible/src/common/common/reading_theme_provider.dart';
import 'package:bible/src/common/common/selection_provider.dart';
import 'package:bible/src/features/bible/bible_view.dart';
import 'package:bible/src/features/settings/presentation/settings_view.dart';
import 'package:bible/src/features/wip/app_shell.dart';
import 'package:bible/src/features/wip/home_view.dart';
import 'package:bible/src/features/wip/my_church.dart';
import 'package:bible/src/routes/routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'src/common/common/shared/theme_provider.dart';
import 'src/features/theme/colors.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        themeProvider,
        readingThemeProvider,
        readingStateProvider,
        metaTranslationProvider,
      ],
      child: Consumer<ThemeProvider>(builder: (context, state, _) {
        return MaterialApp(
          title: 'Flutter Demo',
          debugShowCheckedModeBanner: false,
          themeMode: state.themeMode,
          theme: lightTheme,
          darkTheme: darkTheme,
          home: Scaffold(
              body: Provider(
                  create: (context) => SelectionProvider(
                        context,
                        context.read<ReadingStateProvider>(),
                      ),
                  child: AppShell())),
          // routes: {
          //   Routes.bible: (c) => BibleView(),
          //   Routes.church: (c) => MyChurchView(),
          //   Routes.home: (c) => HomeView(),
          //   Routes.settings: (c) => SettingsView(),
          // },
          // initialRoute: Routes.home,
          // onGenerateRoute: onGenerateRoute,
          // initialRoute: Routes.home,
        );
      }),
    );
  }
}
