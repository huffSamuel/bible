import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'reader_theme.dart';
import 'reader_theme_preview.dart';
import '../reading_theme_provider.dart';

class ReaderBottomSheetRootView extends StatelessWidget {
  final VoidCallback openFontTab;
  final VoidCallback openThemeTab;

  const ReaderBottomSheetRootView({
    super.key,
    required this.openFontTab,
    required this.openThemeTab,
  });

  OutlinedBorder get _firstButtonShape => const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12),
          bottomLeft: Radius.circular(12),
        ),
      );

  OutlinedBorder get _endButtonShape => const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(12),
          bottomRight: Radius.circular(12),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Row(
            children: [
              Expanded(
                child: FilledButton.tonal(
                  style: FilledButton.styleFrom(
                    backgroundColor:
                        Theme.of(context).colorScheme.surfaceContainerHigh,
                    padding: EdgeInsets.zero,
                    shape: _firstButtonShape,
                  ),
                  child: const Icon(Icons.text_decrease),
                  onPressed: () {
                    context.read<ReadingThemeProvider>().scaleDown();
                  },
                ),
              ),
              const SizedBox(width: 2),
              Expanded(
                child: FilledButton.tonal(
                  style: FilledButton.styleFrom(
                    backgroundColor:
                        Theme.of(context).colorScheme.surfaceContainerHigh,
                    padding: EdgeInsets.zero,
                    shape: _endButtonShape,
                  ),
                  onPressed: () {
                    context.read<ReadingThemeProvider>().scaleUp();
                  },
                  child: const Icon(Icons.text_increase),
                ),
              ),
            ],
          ),
        ),
        Consumer<ReadingThemeProvider>(
          builder: (context, theme, child) => ListTile(
            title: const Text('Font'),
            subtitle: Text(theme.fontFamily),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => openFontTab(),
          ),
        ),
        Consumer<ReadingThemeProvider>(
          builder: (c, t, _) => Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Builder(builder: (context) {
                  final theme = ReaderTheme.fromTheme(Theme.of(context));

                  return ReaderThemePreview(
                    theme: theme,
                    selected: t.theme == null || theme.equals(t.theme),
                  );
                }),
                ...ReaderThemes.all.map(
                  (x) => ReaderThemePreview(
                    theme: x,
                    selected: x.equals(t.theme),
                  ),
                ),
              ],
            ),
          ),
        ),
        const Spacer(),
        Align(
          alignment: Alignment.bottomRight,
          child: FilledButton.tonalIcon(
            onPressed: () {},
            icon: Icon(Icons.chevron_right),
            iconAlignment: IconAlignment.end,
            label: Text('More Settings'),
          ),
        ),
      ],
    );
  }
}
