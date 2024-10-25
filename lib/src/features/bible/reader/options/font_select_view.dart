import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'font_select_list_tile.dart';
import '../../../../common/common/reading_theme_provider.dart';

class FontSelectView extends StatelessWidget {
  final VoidCallback onBackTapped;

  const FontSelectView({
    super.key,
    required this.onBackTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ReadingThemeProvider>(
      builder: (context, theme, child) => ListView(children: [
        child!,
        ...theme.fontFamilies.map(
          (x) => FontSelectListTile(
            fontFamily: x,
            onTap: () => theme.setFontFamily(x),
            selected: theme.textTheme.fontFamily == x,
          ),
        ),
        FontSelectListTile(
          fontFamily: 'Some fake font',
          onTap: () {},
          available: false,
        )
      ]),
      child: Align(
        alignment: Alignment.topLeft,
        child: IconButton(
          icon: Icon(Icons.chevron_left),
          onPressed: onBackTapped,
        ),
      ),
    );
  }
}
