import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../common/common/bible_repository_provider.dart';
import '../../common/common/meta_book_provider.dart';
import '../../common/common/meta_translation_provider.dart';
import '../../common/common/reading_state_provider.dart';
import '../../common/common/reading_theme_provider.dart';
import 'reader/bible_page.dart';
import 'routes.dart';
import 'reader_select/presentation/table_of_contents.dart';

class BibleView extends StatelessWidget {
  final ScrollController controller;

  const BibleView({
    super.key,
    required this.controller,
  });

  Route<dynamic> _onGenerateRoute(RouteSettings settings) {
    Widget view;

    switch (settings.name) {
      case BibleRoutes.reader:
        view = BiblePage(
          controller: controller,
        );
      case BibleRoutes.tableOfContents:
        view = const TableOfContents();
      default:
        throw Error();
    }
    return MaterialPageRoute(
      builder: (context) => view,
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        bibleRepositoryProvider,
        metaTranslationProvider,
        metaBookProvider,
        readingStateProvider,
        readingThemeProvider,
      ],
      child: Navigator(
        onGenerateRoute: _onGenerateRoute,
        initialRoute: 'reader',
      ),
    );
  }
}
