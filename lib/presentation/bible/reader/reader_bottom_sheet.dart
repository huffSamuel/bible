import 'package:bible/presentation/bible/reader/theme_select_view.dart';
import 'package:flutter/material.dart';

import '../../shared/bottom_sheet_content.dart';
import 'font_select_view.dart';
import 'reader_bottom_sheet_root_view.dart';

// colors
// screen brightness
// continuous scrolling
// spacing
//

class ReaderBottomSheet extends StatefulWidget {
  const ReaderBottomSheet({super.key});

  @override
  State<ReaderBottomSheet> createState() => _ReaderBottomSheetState();
}

class _ReaderBottomSheetState extends State<ReaderBottomSheet>
    with SingleTickerProviderStateMixin {
  late final TabController _controller;

  @override
  void initState() {
    _controller = TabController(
      length: 3,
      vsync: this,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      controller: _controller,
      children: [
        BottomSheetContent(
          child: ReaderBottomSheetRootView(
            openFontTab: () => _controller.animateTo(1),
            openThemeTab: () => _controller.animateTo(2),
          ),
        ),
        BottomSheetContent(
          child: FontSelectView(
            onBackTapped: () => _controller.animateTo(0),
          ),
        ),
        BottomSheetContent(
          child: ThemeSelectView(
            onBackTapped: () => _controller.animateTo(0),
          ),
        ),
      ],
    );
  }
}
