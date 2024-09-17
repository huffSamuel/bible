import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'presentation/bible/bible_view.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const MyApp());
}

ThemeData _createTheme() {
  return ThemeData(
    primaryColor: Color(0xf8f7f6),
    brightness: Brightness.light,
    useMaterial3: true,
    textTheme: GoogleFonts.montserratTextTheme(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: _createTheme(),
      home: BibleView(),
    );
  }
}
