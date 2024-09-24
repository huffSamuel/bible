import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'options/reader_bottom_sheet.dart';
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

  bool _expanded = true;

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

  bool _onNotification(UserScrollNotification not) {
    if(not.direction == ScrollDirection.reverse && _expanded) {
      setState(() {
        _expanded = false;
      });
    } else if (not.direction == ScrollDirection.forward && !_expanded) {
      setState(() {
        _expanded = true;
      });
    }

    return true;
  }

  @override
  Widget build(BuildContext context) {
    return NotificationListener<UserScrollNotification>(
      child: Consumer<ReadingThemeProvider>(
        builder: (
          c,
          theme,
          child,
        ) {
          final t = Theme.of(c);

          return AnimatedTheme(
            curve: Curves.easeIn,
            // TODO: There HAS to be a better way :D But this works... except for icons
            data: t.copyWith(
              brightness: theme.theme?.brightness,
              canvasColor: Colors.yellow,
              iconTheme: t.iconTheme.copyWith(
                color: theme.theme?.fontColor,
              ),
              colorScheme: t.colorScheme.copyWith(
                surface: theme.theme?.paperColor,
                onSurface: theme.theme?.fontColor,
              ),
              scaffoldBackgroundColor: theme.theme?.paperColor,
              textTheme: t.textTheme.apply(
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
          body: Column(
            children: [
              ConstrainedBox(
                constraints: BoxConstraints.tightFor(height: MediaQuery.of(context).size.height - (_expanded ? 76 : 20),),
                child: ReadingView(
                  controller: _scrollController,
                  onShowBottomSheet: () => _showBottomSheet(context),
                ),
              ),
              Container(
                height: _expanded ? 76 : 20,
                color: _expanded ? Colors.blue : Colors.red,
              )
            ],
          ),
        ),
      ),
      onNotification: _onNotification,
    );
  }
}
