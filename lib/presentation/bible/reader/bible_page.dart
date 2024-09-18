import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'reader_bottom_sheet.dart';
import 'reader_view.dart';
import 'reading_theme_provider.dart';

class LineParser {
  Future<List<String>> parseSpans() async {
    final file =
        await rootBundle.loadString('assets/eng/02-GENeng-kjv2006.usfm');
    return LineSplitter.split(file).toList();
  }
}

class BiblePage extends StatefulWidget {
  const BiblePage({super.key});

  @override
  State<BiblePage> createState() => _BiblePageState();
}

class _BiblePageState extends State<BiblePage> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    _scrollController = ScrollController();
    super.initState();
  }

  @override
  void deactivate() {
    _scrollController.dispose();

    super.deactivate();
  }

  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => const ReaderBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ReadingThemeProvider>(
      builder: (
        c,
        theme,
        child,
      ) {
        return AnimatedTheme(
          curve: Curves.easeIn,
          // TODO: There HAS to be a better way :D But this works except for icons
          data: Theme.of(c).copyWith(
            brightness: theme.theme?.brightness,
            canvasColor: Colors.yellow,
            iconTheme: Theme.of(c).iconTheme.copyWith(
                  color: theme.theme?.fontColor,
                ),
            colorScheme: Theme.of(c).colorScheme.copyWith(
                  surface: theme.theme?.paperColor,
                  onSurface: theme.theme?.fontColor,
                ),
            scaffoldBackgroundColor: theme.theme?.paperColor,
            textTheme: Theme.of(c).textTheme.apply(
                  fontFamily: theme.fontFamily,
                  bodyColor: theme.theme?.fontColor,
                  displayColor: theme.theme?.fontColor,
                  decorationColor: theme.theme?.fontColor,
                ),
          ),
          child: child!,
        );
      },
      child: Scaffold(
        body: ReadingView(
          controller: _scrollController,
          onShowBottomSheet: () => _showBottomSheet(context),
        ),
      ),
    );
  }
}
