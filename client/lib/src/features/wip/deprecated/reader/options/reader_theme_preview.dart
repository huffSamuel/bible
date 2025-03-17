import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../extensions/brightness_extension.dart';
import '../../../theme/data/theme_provider.dart';
import '../../../theme/domain/colors.dart';
import '../../../theme/domain/reader_color_scheme.dart';

class ReaderThemePreview extends ConsumerWidget {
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
  Widget build(BuildContext context, WidgetRef ref) {
    final colorScheme = readerColorScheme.colorScheme;

    return GestureDetector(
      onTap: () {
        ref.read(themeProvider).setReaderScheme(readerColorScheme);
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
