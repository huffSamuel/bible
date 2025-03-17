import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../extensions/brightness_extension.dart';
import '../../../theme/domain/colors.dart';
import '../data/reader_settings_provider.dart';

class ReaderSelectFontView extends ConsumerWidget {
  final VoidCallback onBackTapped;

  const ReaderSelectFontView({
    super.key,
    required this.onBackTapped,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = ref.watch(readerSettingsProvider);

    return ListView(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: IconButton(
            icon: Icon(Icons.chevron_left),
            onPressed: onBackTapped,
          ),
        ),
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
      ],
    );
  }
}

class FontSelectListTile extends StatelessWidget {
  final String fontFamily;
  final bool selected;
  final bool available;
  final VoidCallback onTap;

  const FontSelectListTile({
    super.key,
    required this.fontFamily,
    required this.onTap,
    this.selected = false,
    this.available = true,
  });

  Widget? _trailing(BuildContext context) {
    if (selected) {
      return const Icon(Icons.check);
    }

    if (available) {
      return null;
    }

    return Icon(Icons.download);
  }

  Widget? _subtitle() {
    if (available) {
      return const Text(
        'The quick brown fox jumps over the lazy dog',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(fontFamily),
      subtitleTextStyle: DefaultTextStyle.of(context).style.copyWith(
            fontFamily: fontFamily,
            color: Theme.of(context).brightness.map(
                  dark: notQuiteWhite,
                  light: notQuiteBlack,
                ),
          ),
      onTap: onTap,
      subtitle: _subtitle(),
      trailing: _trailing(context),
    );
  }
}
