import 'package:bible/src/common/common/meta_translation_provider.dart';
import 'package:bible/src/common/common/reading_state_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'src/common/common/reading_theme_provider.dart';
import 'src/common/common/shared/theme_provider.dart';
import 'src/features/theme/colors.dart';
import 'src/features/wip/app_shell.dart';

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
        metaTranslationProvider,
        readingStateProvider,
      ],
      child: Consumer<ThemeProvider>(builder: (context, state, _) {
        return MaterialApp(
          title: 'Flutter Demo',
          debugShowCheckedModeBanner: false,
          themeMode: state.themeMode,
          theme: lightTheme,
          darkTheme: darkTheme,
          home: AppShell(),
        );
      }),
    );
  }
}
