import 'reader_bottom_sheet_root_view.dart';
import 'reader_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'font_select_list_tile.dart';
import 'reading_theme_provider.dart';

class ThemeSelectView extends StatelessWidget {
  final VoidCallback onBackTapped;

  const ThemeSelectView({
    super.key,
    required this.onBackTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ReadingThemeProvider>(
      builder: (context, theme, child) => Padding(
        padding: const EdgeInsets.only(
          left: 16.0,
          right: 16.0,
          top: 8.0,
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ReaderTheme.fromTheme(Theme.of(context)),
                ReaderTheme(
                  paperColor: Color(0xffedfef6),
                  fontColor: Color(0xff032214),
                  brightness: Brightness.light,
                ),
                ReaderTheme(
                  paperColor: Color(0xffeef0fe),
                  fontColor: Color(0xff02061e),
                  brightness: Brightness.light,
                ),
                ReaderTheme(
                  paperColor: Color(0xfffbe8d6),
                  fontColor: Color(0xff0e0a06),
                  brightness: Brightness.light,
                ),
                ReaderTheme(
                  paperColor: Color(0xff09040d),
                  fontColor: Color(0xffece4f4),
                  brightness: Brightness.dark,
                ),
                ReaderTheme(
                  paperColor: Color(0xff18080a),
                  fontColor: Color(0xfff4dcde),
                  brightness: Brightness.dark,
                )
              ]
                  .map(
                    (x) => ReaderThemePreview(theme: x),
                  )
                  .toList(),
            ),
            SwitchListTile.adaptive(
              title: Text('Auto Dark Mode'),
              value: false,
              onChanged: (bool value) {},
            )
          ],
        ),
      ),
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
