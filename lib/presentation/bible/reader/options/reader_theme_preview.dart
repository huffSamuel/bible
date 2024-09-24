import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'reader_theme.dart';
import '../reading_theme_provider.dart';

class ReaderThemePreview extends StatelessWidget {
  final ReaderTheme theme;
  final bool selected;

  const ReaderThemePreview({
    super.key,
    required this.theme,
    required this.selected,
  });

  double _borderWidth() => selected ? 3 : 1;
  Color _borderColor(ThemeData themeData) {
    if (!selected) {
      return themeData.colorScheme.onSurface;
    }

    switch (theme.brightness) {
      case Brightness.dark:
        return themeData.colorScheme.primary;
      case Brightness.light:
        return themeData.colorScheme.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<ReadingThemeProvider>().setTheme(theme);
      },
      child: Column(
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 150),
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(4.0),
              color: theme.paperColor,
              border: Border.all(
                width: _borderWidth(),
                color: _borderColor(Theme.of(context)),
              ),
            ),
            height: 48,
            width: 48,
            child: Center(
              child: Text(
                'Aa',
                style: TextStyle(
                  color: theme.fontColor,
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
