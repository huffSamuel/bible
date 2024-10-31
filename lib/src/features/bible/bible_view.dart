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


  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        bibleRepositoryProvider,
        metaBookProvider,
        readingThemeProvider,
        
      ],
      child: BiblePage(controller: controller),
    );
  }
}
