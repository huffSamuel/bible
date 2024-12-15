import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'reader/data/reader_settings_provider.dart';
import 'reader/bible_reader_page.dart';

class BibleView extends StatelessWidget {
  final ScrollController controller;

  const BibleView({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ReaderSettingsProvider>(
      builder: (
        innerContext,
        theme,
        child,
      ) {
        return BibleReaderPage(controller: controller);
      },
    );
  }
}
