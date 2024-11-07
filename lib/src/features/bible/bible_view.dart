import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../common/common/reading_theme_provider.dart';
import 'reader/bible_page.dart';

class BibleView extends StatelessWidget {
  final ScrollController controller;

  const BibleView({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ReadingThemeProvider>(
      builder: (
        innerContext,
        theme,
        child,
      ) {
        return BiblePage(controller: controller);
      },
    );
  }
}
