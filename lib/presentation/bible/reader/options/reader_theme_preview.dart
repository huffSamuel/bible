import 'package:bible/data/extensions/brightness_extension.dart';
import 'package:bible/presentation/theme/colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../reading_theme_provider.dart';

class ReaderThemePreview extends StatelessWidget {
  final ColorScheme colorScheme;
  final bool selected;

  const ReaderThemePreview({
    super.key,
    required this.colorScheme,
    required this.selected,
  });

  double get _borderWidth => selected ? 3 : 1;

  Color _borderColor(ThemeData themeData) {
    if (!selected) {
      return themeData.colorScheme.onSurface;
    }

    return themeData.colorScheme.primary;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        context.read<ReadingThemeProvider>().setTheme(colorScheme);
      },
      child: Column(
        children: [
          AnimatedContainer(
            duration: Duration(milliseconds: 150),
            decoration: BoxDecoration(
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(4.0),
              color: colorScheme.surface,
              border: Border.all(
                width: _borderWidth,
                color: _borderColor(Theme.of(context)),
              ),
            ),
            height: 48,
            width: 48,
            child: Center(
              child: Text(
                'Aa',
                style: TextStyle(
                  color: colorScheme.brightness.map(
                    dark: notQuiteWhite,
                    light: notQuiteBlack,
                  ),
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
