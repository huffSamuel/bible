import 'package:bible/src/extensions/brightness_extension.dart';
import 'package:bible/src/features/theme/domain/reader_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../theme/data/theme_provider.dart';
import '../../../theme/domain/colors.dart';

class ReaderThemePreview extends StatelessWidget {
  final ReaderColorScheme readerColorScheme;
  final bool selected;

  const ReaderThemePreview({
    super.key,
    required this.readerColorScheme,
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
    final colorScheme = readerColorScheme.colorScheme;

    return GestureDetector(
      onTap: () {
        context.read<ThemeProvider>().setReaderScheme(readerColorScheme);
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
