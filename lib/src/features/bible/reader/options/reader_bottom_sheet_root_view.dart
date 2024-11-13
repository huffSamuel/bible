import 'package:bible/src/features/theme/data/theme_provider.dart';
import 'package:bible/src/features/theme/data/theme_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/reader_settings_provider.dart';
import 'reader_theme_preview.dart';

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
                    context.read<ReaderSettingsProvider>().scaleDown();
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
                    context.read<ReaderSettingsProvider>().scaleUp();
                  },
                  child: const Icon(Icons.text_increase),
                ),
              ),
            ],
          ),
        ),
        Consumer<ReaderSettingsProvider>(
          builder: (context, theme, child) => ListTile(
            title: const Text('Font'),
            subtitle: Text(theme.textTheme.fontFamily),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => openFontTab(),
          ),
        ),
        Consumer<ThemeProvider>(
          builder: (c, t, _) => Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ...t.readerColorSchemes.map(
                  (x) => ReaderThemePreview(
                    readerColorScheme: x,
                    selected: x.id == t.readerColorScheme.id,
                  ),
                ),
              ],
            ),
          ),
        ),
        const Spacer(),
        const Align(
          alignment: Alignment.bottomRight,
          child: _MoreSettingsButton(),
        ),
      ],
    );
  }
}

class _MoreSettingsButton extends StatelessWidget {
  const _MoreSettingsButton();

  @override
  Widget build(BuildContext context) => FilledButton.tonalIcon(
        onPressed: () {
          // Navigator.of(context)
          //     .parent!
          //     .push(MaterialPageRoute(builder: (c) => SettingsPage()));
        },
        icon: const Icon(Icons.chevron_right),
        iconAlignment: IconAlignment.end,
        label: const Text('More Settings'),
      );
}
