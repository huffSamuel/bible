import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'src/features/bible/bible_view.dart';
import 'src/features/common/shared/theme_provider.dart';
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
      providers: [themeProvider],
      child: Consumer<ThemeProvider>(builder: (context, state, _) {
        return MaterialApp(
          title: 'Flutter Demo',
          debugShowCheckedModeBanner: false,
          themeMode: state.themeMode,
          theme: lightTheme,
          darkTheme: darkTheme,
          home: BibleView(),
        );
      }),
    );
  }
}
