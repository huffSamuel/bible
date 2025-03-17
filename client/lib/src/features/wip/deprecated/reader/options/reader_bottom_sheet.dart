import 'package:flutter/material.dart';

import '../../../../../common/common/shared/bottom_sheet_content.dart';
import 'reader_bottom_sheet_root_view.dart';
import 'reader_select_font_view.dart';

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
      length: 2,
      vsync: this,
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return TabBarView(
      physics: const NeverScrollableScrollPhysics(),
      controller: _controller,
      children: [
        BottomSheetContent(
          child: ReaderBottomSheetRootView(
            openFontTab: () => _controller.animateTo(1),
            openThemeTab: () => _controller.animateTo(2),
          ),
        ),
        BottomSheetContent(
          child: ReaderSelectFontView(
            onBackTapped: () => _controller.animateTo(0),
          ),
        ),
      ],
    );
  }
}
