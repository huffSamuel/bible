import 'package:bible/presentation/bible/reader/reading_theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ReaderBottomSheetRootView extends StatelessWidget {
  final VoidCallback openFontTab;

  const ReaderBottomSheetRootView({super.key, required this.openFontTab});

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
        )
      ],
    );
  }
}
