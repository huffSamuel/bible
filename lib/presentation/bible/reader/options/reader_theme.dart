import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../theme/colors.dart';
import '../reading_theme_provider.dart';

class ReaderThemes {
  static final all = [
    lightScheme,
    create(
      seedColor: const Color.fromARGB(255, 49, 1, 6),
    ),
    create(
      seedColor: const Color(0xfff5edd6),
    ),
    darkScheme,
    create(
      seedColor: const Color.fromARGB(255, 9, 9, 13),
      brightness: Brightness.dark,
      variant: DynamicSchemeVariant.fruitSalad
    ),
    // ReaderTheme(
    //   color: notQuiteWhite,
    // ),
    // ReaderTheme(
    //   color: Colors.blue,
    // ),
    // ReaderTheme(
    //   color: Colors.yellow[100]!,
    // ),
    // ReaderTheme(
    //   color: Colors.blueGrey[900]!,
    //   brightness: Brightness.dark,
    // ),
    // ReaderTheme(
    //   color: const Color.fromARGB(255, 43, 9, 7),
    //   brightness: Brightness.dark,
    // ),
  ];
}

class ReaderTextTheme extends StatelessWidget {
  final Widget child;

  const ReaderTextTheme({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Consumer<ReadingThemeProvider>(
      builder: (innerContext, themeProvider, _) => DefaultTextStyle(
        style: themeProvider.textStyle,
        child: child,
      ),
    );
  }
}
